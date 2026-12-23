// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:on_popup_window_widget/on_popup_window_widget.dart';

final ThemeData _theme = ThemeData(
    useMaterial3: true, buttonTheme: const ButtonThemeData(height: 48));

Widget _app(Widget popup) => MaterialApp(
      theme: _theme,
      home: Material(type: MaterialType.transparency, child: popup),
    );

void _setView(WidgetTester tester, Size size, {double keyboard = 0}) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
  addTearDown(tester.view.reset);
}

/// Counts how often its state is created, to detect a rebuilt subtree.
class _StateProbe extends StatefulWidget {
  const _StateProbe();

  static int created = 0;

  @override
  State<_StateProbe> createState() => _StateProbeState();
}

class _StateProbeState extends State<_StateProbe> {
  @override
  void initState() {
    super.initState();
    _StateProbe.created++;
  }

  @override
  Widget build(BuildContext context) => const TextField();
}

/// The window's surface: the Material that paints the elevation.
Finder _window() => find
    .descendant(
        of: find.byType(OnPopupWindowWidget), matching: find.byType(Material))
    .first;

void main() {
  testWidgets('shows title, child, footer and overlap children',
      (tester) async {
    _setView(tester, const Size(390, 844));
    await tester.pumpWidget(_app(const OnPopupWindowWidget(
      title: Text('Title'),
      footer: Text('Footer'),
      overlapChildren: [Positioned(top: 0, right: 0, child: Text('Close'))],
      child: Text('Body'),
    )));
    await tester.pumpAndSettle();

    for (final text in ['Title', 'Body', 'Footer', 'Close']) {
      expect(find.text(text), findsOneWidget);
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('shows in a dialog and is not scaled on a phone', (tester) async {
    _setView(tester, const Size(390, 844));
    late BuildContext context;
    await tester.pumpWidget(MaterialApp(
      theme: _theme,
      home: Builder(builder: (c) {
        context = c;
        return const Scaffold();
      }),
    ));
    showDialog<void>(
      context: context,
      builder: (_) =>
          const OnPopupWindowWidget(title: Text('Title'), child: Text('Body')),
    );
    await tester.pumpAndSettle();

    expect(find.text('Body'), findsOneWidget);
    expect(find.byType(FittedBox), findsNothing);
  });

  testWidgets('mainWindowAlignment moves the window', (tester) async {
    _setView(tester, const Size(390, 844));
    await tester
        .pumpWidget(_app(const OnPopupWindowWidget(child: Text('Body'))));
    await tester.pumpAndSettle();
    final Rect centered = tester.getRect(_window());

    await tester.pumpWidget(_app(const OnPopupWindowWidget(
        mainWindowAlignment: Alignment.bottomCenter, child: Text('Body'))));
    await tester.pumpAndSettle();
    final Rect bottom = tester.getRect(_window());

    expect(bottom.bottom, greaterThan(centered.bottom));
    expect(bottom.bottom, lessThanOrEqualTo(844));
  });

  testWidgets('mainWindowPadding and intend set the space around the window',
      (tester) async {
    _setView(tester, const Size(390, 844));
    // contentPadding p = 10, intend 2 -> 20, plus mainWindowPadding 30 = 50.
    await tester.pumpWidget(_app(const OnPopupWindowWidget(
      contentPadding: 10,
      intend: 2,
      mainWindowPadding: EdgeInsets.all(30),
      mainWindowAlignment: Alignment.topLeft,
      child: Text('Body'),
    )));
    await tester.pumpAndSettle();

    expect(tester.getTopLeft(_window()), const Offset(50, 50));
  });

  testWidgets('keeps child state and focus while the keyboard opens and closes',
      (tester) async {
    // A landscape phone: the keyboard pushes the free height below the
    // responsive threshold, so the layout switches while the field is focused.
    _setView(tester, const Size(800, 400));
    _StateProbe.created = 0;
    await tester.pumpWidget(_app(
        const OnPopupWindowWidget(title: Text('Title'), child: _StateProbe())));
    await tester.tap(find.byType(TextField));
    await tester.pump();

    for (final keyboard in [100.0, 200.0, 0.0, 200.0]) {
      _setView(tester, const Size(800, 400), keyboard: keyboard);
      await tester.pump();
    }
    await tester.pumpAndSettle();

    expect(_StateProbe.created, 1);
    final editable = tester.state<EditableTextState>(find.byType(EditableText));
    expect(editable.widget.focusNode.hasFocus, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('widgetMode scales down to fit a small box', (tester) async {
    _setView(tester, const Size(390, 844));
    await tester.pumpWidget(_app(const Center(
      child: SizedBox(
        width: 150,
        height: 100,
        child: OnPopupWindowWidget.widgetMode(
          title: Text('Title'),
          child: SizedBox(width: 300, height: 300),
        ),
      ),
    )));
    await tester.pumpAndSettle();

    expect(find.byType(FittedBox), findsOneWidget);
    final Size size = tester.getSize(find.byType(FittedBox));
    expect(size.width, lessThanOrEqualTo(150));
    expect(size.height, lessThanOrEqualTo(100));
    expect(tester.takeException(), isNull);
  });

  test('inverseCanvasColor inverts RGB and keeps opacity', () {
    const popup = OnPopupWindowWidget(child: SizedBox());
    for (final int argb in [
      0xFF123456, 0xFFFFFFFF, 0xFF000000, 0x80FF0000, 0xFFFAFAFA, 0xFF303030,
      0xFFFEF7FF, // Material 3 light surface
    ]) {
      // ignore: deprecated_member_use
      final int inv = popup.inverseCanvasColor(Color(argb)).value;
      expect(inv >> 24, argb >> 24,
          reason: 'alpha of ${argb.toRadixString(16)}');
      for (final int shift in [16, 8, 0]) {
        final int want = 255 - ((argb >> shift) & 0xFF);
        expect(((inv >> shift) & 0xFF) - want, inInclusiveRange(-1, 1),
            reason: 'channel $shift of ${argb.toRadixString(16)}');
      }
    }
  });

  testWidgets('nested popups each keep their own state', (tester) async {
    _setView(tester, const Size(400, 800));
    _StateProbe.created = 0;
    late BuildContext context;
    await tester.pumpWidget(MaterialApp(
      theme: _theme,
      home: Builder(builder: (c) {
        context = c;
        return const Scaffold();
      }),
    ));
    showDialog<void>(
        context: context,
        builder: (_) => const OnPopupWindowWidget(child: _StateProbe()));
    await tester.pumpAndSettle();
    showDialog<void>(
        context: context,
        builder: (_) =>
            const OnPopupWindowWidget(intend: 2, child: _StateProbe()));
    await tester.pumpAndSettle();

    // Rotate so both popups switch layout.
    _setView(tester, const Size(800, 300));
    await tester.pumpAndSettle();

    expect(_StateProbe.created, 2);
    expect(tester.takeException(), isNull);
  });

  group('OnPopupWindowDefaultValues', () {
    tearDown(OnPopupWindowDefaultValues.reset);

    Color windowColor(WidgetTester tester) {
      final Container box = tester.widget<Container>(find
          .descendant(
              of: find.byType(Material).last, matching: find.byType(Container))
          .first);
      return (box.decoration! as BoxDecoration).color!;
    }

    testWidgets('a global default is used when the widget sets none',
        (tester) async {
      OnPopupWindowDefaultValues.backgroundColor = Colors.red;
      OnPopupWindowDefaultValues.mainWindowAlignment = Alignment.topCenter;
      _setView(tester, const Size(400, 800));
      await tester.pumpWidget(_app(const OnPopupWindowWidget(
          child: SizedBox(key: Key('c'), width: 100, height: 100))));

      expect(windowColor(tester), Colors.red);
      final Align align = tester.widget<Align>(find
          .ancestor(
              of: find.byType(Material).last, matching: find.byType(Align))
          .last);
      expect(align.alignment, Alignment.topCenter);
    });

    testWidgets('the widget value wins over the global default',
        (tester) async {
      OnPopupWindowDefaultValues.backgroundColor = Colors.red;
      _setView(tester, const Size(400, 800));
      await tester.pumpWidget(_app(const OnPopupWindowWidget(
          backgroundColor: Colors.green,
          child: SizedBox(width: 100, height: 100))));

      expect(windowColor(tester), Colors.green);
    });
  });

  group('maxWindowWidth and maxWindowHeight', () {
    tearDown(OnPopupWindowDefaultValues.reset);

    // Asks for far more room than any limit, so the limit decides the size.
    const Widget big = SizedBox(width: 2000, height: 2000);

    testWidgets('limit the window in portrait', (tester) async {
      _setView(tester, const Size(600, 1000));
      await tester.pumpWidget(_app(const OnPopupWindowWidget(
          maxWindowWidth: 250, maxWindowHeight: 300, child: big)));

      expect(tester.getSize(find.byType(Material).last), const Size(250, 300));
    });

    testWidgets('limit the window in landscape too', (tester) async {
      _setView(tester, const Size(1000, 600));
      await tester.pumpWidget(_app(const OnPopupWindowWidget(
          maxWindowWidth: 250, maxWindowHeight: 300, child: big)));

      expect(tester.getSize(find.byType(Material).last), const Size(250, 300));
    });

    testWidgets('work as global defaults', (tester) async {
      OnPopupWindowDefaultValues.maxWindowWidth = 250;
      OnPopupWindowDefaultValues.maxWindowHeight = 300;
      _setView(tester, const Size(600, 1000));
      await tester.pumpWidget(_app(const OnPopupWindowWidget(child: big)));

      expect(tester.getSize(find.byType(Material).last), const Size(250, 300));
    });
  });
}
