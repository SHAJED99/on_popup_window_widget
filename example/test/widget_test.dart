import 'package:flutter_test/flutter_test.dart';

import 'package:example/main.dart';
import 'package:on_popup_window_widget/on_popup_window_widget.dart';

void main() {
  testWidgets('example app opens a popup', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Press here'), findsOneWidget);

    await tester.tap(find.text('Press here'));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('Please select your Language'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('global defaults apply to a popup that sets no style',
      (WidgetTester tester) async {
    setPopupDefaults();
    addTearDown(OnPopupWindowDefaultValues.reset);
    await tester.pumpWidget(const MyApp());

    final Finder button = find.text('Global defaults');
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));

    final Finder title = find.text('Global defaults').last;
    final Finder window = find
        .ancestor(of: title, matching: find.byType(OnPopupWindowWidget))
        .first;
    expect(tester.getCenter(title).dx,
        moreOrLessEquals(tester.getCenter(window).dx, epsilon: 1));
    expect(tester.takeException(), isNull);
  });
}
