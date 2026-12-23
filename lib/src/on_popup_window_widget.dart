// material_ui would be a separate copy of Material that apps on
// flutter/material.dart do not see (their Theme, their TextField's Material).
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'on_popup_window_default_values.dart';

/// Short name for the global defaults, used in [OnPopupWindowWidget.buildWidget].
typedef _D = OnPopupWindowDefaultValues;

class OnPopupWindowWidget extends StatelessWidget {
  const OnPopupWindowWidget(
      {Key? key,
      this.mainWindowAlignment,
      this.borderRadius,
      this.child,
      this.contentPadding,
      this.centerTitle,
      this.defaultTextStyle,
      this.defaultTextAlign,
      this.duration,
      this.footer,
      this.mainWindowPadding,
      this.mainWindowMaxPadding,
      this.smallerMaxSize,
      this.biggerMaxSize,
      this.maxWindowWidth,
      this.maxWindowHeight,
      this.title,
      this.divider,
      this.supportedOrientation,
      this.titleTextStyle,
      this.windowElevation,
      this.overlapChildren = const [],
      this.useMaterial3,
      this.fontColor,
      this.childScrollController,
      this.intend = 1,
      this.animationCurve,
      this.responsiveMinSize,
      this.backgroundColor,
      this.noScrollingChild})
      : _fullScreenMode = true,
        super(key: key);

  const OnPopupWindowWidget.widgetMode(
      {Key? key,
      this.mainWindowAlignment,
      this.borderRadius,
      this.child,
      this.contentPadding,
      this.centerTitle,
      this.defaultTextStyle,
      this.defaultTextAlign,
      this.duration,
      this.footer,
      this.mainWindowPadding,
      this.mainWindowMaxPadding,
      this.smallerMaxSize,
      this.biggerMaxSize,
      this.maxWindowWidth,
      this.maxWindowHeight,
      this.title,
      this.divider,
      this.supportedOrientation,
      this.titleTextStyle,
      this.windowElevation,
      this.overlapChildren = const [],
      this.useMaterial3,
      this.fontColor,
      this.childScrollController,
      this.intend = 1,
      this.animationCurve,
      this.responsiveMinSize,
      this.backgroundColor,
      this.noScrollingChild})
      : _fullScreenMode = false,
        super(key: key);

  /// Window bigger max size
  /// Default: theme.buttonTheme.height * 15
  final double? biggerMaxSize;

  /// Max window width in both orientations. Overrides the width that
  /// [biggerMaxSize] or [smallerMaxSize] would give.
  final double? maxWindowWidth;

  /// Max window height in both orientations. Overrides the height that
  /// [biggerMaxSize] or [smallerMaxSize] would give.
  final double? maxWindowHeight;

  /// Default: BorderRadius.circular(theme.buttonTheme.height/2)
  final BorderRadiusGeometry? borderRadius;

  /// Default: theme.appBarTheme.centerTitle ?? false
  final bool? centerTitle;

  /// Popup window child
  final Widget? child;

  /// Child ScrollController
  final ScrollController? childScrollController;

  /// Default: theme.buttonTheme.height/2
  final double? contentPadding;

  /// Child and footer text align
  final TextAlign? defaultTextAlign;

  /// Child and footer text style
  /// Default: theme.dialogTheme.contentTextStyle ?? theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.onSurface) ?? const TextStyle(),
  final TextStyle? defaultTextStyle;

  /// Default: Divider(height: 0)
  final Widget? divider;

  /// Container size changing animation duration
  final Duration? duration;

  /// Default font color
  final Color? fontColor;

  /// Popup window footer
  final Widget? footer;

  /// Main window intend. Use this if you have nested window. For first window intend = 1, next window intend = 2
  final int intend;

  /// Popup window alignment on the screen
  final AlignmentGeometry? mainWindowAlignment;

  /// Max popup window padding from screen
  /// Default: (contentPadding ?? theme.buttonTheme.height / 2) * 4
  final double? mainWindowMaxPadding;

  /// Popup window padding from screen
  final EdgeInsetsGeometry? mainWindowPadding;

  /// Overlap children, Positional widget also can use here
  final List<Widget> overlapChildren;

  /// Window smaller max size
  /// Default: theme.buttonTheme.height * 10
  final double? smallerMaxSize;

  /// Supported device orientation
  /// Default: null for supporting both landscape and portrait
  final Orientation? supportedOrientation;

  /// Popup window title
  final Widget? title;

  /// Default: theme.dialogTheme.titleTextStyle ?? theme.textTheme.titleMedium?.copyWith(color: theme.colorScheme.onSurface, fontWeight: FontWeight.bold) ?? const TextStyle()
  final TextStyle? titleTextStyle;

  /// User Material 3 theme
  final bool? useMaterial3;

  /// Window elevation
  /// Default: theme.dialogTheme.elevation ?? theme.buttonTheme.height / 2
  final double? windowElevation;

  /// Animation curve
  final Curve? animationCurve;

  /// Min size for responsive behave
  /// Default: smallerMaxSize / 1.5
  final double? responsiveMinSize;

  /// Window background color
  /// Default: material3 ? theme.dialogTheme.backgroundColor : theme.canvasColor
  final Color? backgroundColor;

  /// Child will not scroll. Do not use it if the child is bigger the half of screen size
  final bool? noScrollingChild;

  final bool _fullScreenMode;

  /// The RGB inverse of [color], keeping its opacity. Inverting RGB turns the
  /// hue by 180° and flips the lightness; HSLColor does this on every Flutter
  /// version without the per-channel getters that changed in Flutter 3.27.
  Color inverseCanvasColor(Color color) {
    final HSLColor hsl = HSLColor.fromColor(color);
    return hsl
        .withHue((hsl.hue + 180) % 360)
        .withLightness(1 - hsl.lightness)
        .toColor();
  }

  @override
  Widget build(BuildContext context) {
    MediaQueryData m = MediaQuery.of(context);
    ThemeData theme = Theme.of(context);

    return MediaQuery.removeViewInsets(
      removeLeft: true,
      removeTop: true,
      removeRight: true,
      removeBottom: true,
      context: context,
      child: Container(
        margin: EdgeInsets.only(
            top: m.viewInsets.top,
            bottom: m.viewInsets.bottom,
            left: m.viewInsets.left,
            right: m.viewInsets.right),
        child: LayoutBuilder(
          builder: (_, constraints) {
            return buildWidget(context, constraints, theme);
          },
        ),
      ),
    );
  }

  Widget buildWidget(
      BuildContext context, BoxConstraints box, ThemeData theme) {
    // Each value: the widget's, else the global default
    // (OnPopupWindowDefaultValues), else the built-in one. These locals
    // shadow the fields for the rest of this method.
    final AlignmentGeometry mainWindowAlignment =
        this.mainWindowAlignment ?? _D.mainWindowAlignment ?? Alignment.center;
    final BorderRadiusGeometry? borderRadius =
        this.borderRadius ?? _D.borderRadius;
    final double? contentPadding = this.contentPadding ?? _D.contentPadding;
    final bool? centerTitle = this.centerTitle ?? _D.centerTitle;
    final TextStyle? defaultTextStyle =
        this.defaultTextStyle ?? _D.defaultTextStyle;
    final TextAlign defaultTextAlign =
        this.defaultTextAlign ?? _D.defaultTextAlign ?? TextAlign.center;
    final Duration duration =
        this.duration ?? _D.duration ?? const Duration(milliseconds: 500);
    final EdgeInsetsGeometry? mainWindowPadding =
        this.mainWindowPadding ?? _D.mainWindowPadding;
    final double? mainWindowMaxPadding =
        this.mainWindowMaxPadding ?? _D.mainWindowMaxPadding;
    final double? smallerMaxSize = this.smallerMaxSize ?? _D.smallerMaxSize;
    final double? biggerMaxSize = this.biggerMaxSize ?? _D.biggerMaxSize;
    final double? maxWindowWidth = this.maxWindowWidth ?? _D.maxWindowWidth;
    final double? maxWindowHeight = this.maxWindowHeight ?? _D.maxWindowHeight;
    final Widget? divider = this.divider ?? _D.divider;
    final Orientation? supportedOrientation =
        this.supportedOrientation ?? _D.supportedOrientation;
    final TextStyle? titleTextStyle = this.titleTextStyle ?? _D.titleTextStyle;
    final double? windowElevation = this.windowElevation ?? _D.windowElevation;
    final bool? useMaterial3 = this.useMaterial3 ?? _D.useMaterial3;
    final Color? fontColor = this.fontColor ?? _D.fontColor;
    final Curve animationCurve =
        this.animationCurve ?? _D.animationCurve ?? Curves.easeInOut;
    final double? responsiveMinSize =
        this.responsiveMinSize ?? _D.responsiveMinSize;
    final Color? backgroundColor = this.backgroundColor ?? _D.backgroundColor;
    final bool noScrollingChild =
        this.noScrollingChild ?? _D.noScrollingChild ?? false;

    Size m = Size(box.maxWidth, box.maxHeight);
    // double p = pad(theme);
    double p = contentPadding ?? theme.buttonTheme.height / 2;

    double bh = theme.buttonTheme.height;
    bool landscape = supportedOrientation != null
        ? Orientation.landscape == supportedOrientation
        : MediaQuery.orientationOf(context) == Orientation.landscape;
    double maxS = biggerMaxSize ?? bh * 15;
    double minS = smallerMaxSize ?? (bh * 10);

    double maxWidth = maxWindowWidth ?? (landscape ? maxS : minS);
    double maxHeight = maxWindowHeight ?? (!landscape ? maxS : minS);
    // Small padding when the screen is no bigger than the window along the
    // long axis; mainWindowMaxPadding otherwise.
    bool showPadding = landscape ? m.width < maxWidth : m.height < maxHeight;
    // double p = (contentPadding ?? theme.buttonTheme.height / 2);

    bool material3 = useMaterial3 ?? theme.useMaterial3;
    Color fc = fontColor ??
        (material3
            ? theme.colorScheme.onSurface
            : inverseCanvasColor(theme.canvasColor));

    Widget size([i]) => SizedBox(height: p / (i ?? 2), width: p / (i ?? 2));

    Widget animatedSize2(Widget? innerChild) {
      if (title == null && child == null && footer == null) {
        return const SizedBox();
      }
      return AnimatedContainer(
        // width: maxWidth,
        curve: animationCurve,
        duration: duration,
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: innerChild ?? const SizedBox(),
      );
    }

    Widget titleChild() {
      if (title == null) return const SizedBox();

      bool c = (centerTitle ?? (theme.appBarTheme.centerTitle ?? false));

      return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment:
            c ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          DefaultTextStyle(
            textAlign: c ? TextAlign.center : TextAlign.start,
            style: titleTextStyle ??
                theme.dialogTheme.titleTextStyle ??
                theme.textTheme.titleMedium
                    ?.copyWith(color: fc, fontWeight: FontWeight.bold) ??
                TextStyle(color: fontColor ?? theme.colorScheme.onSurface),
            child: Padding(
                padding: EdgeInsets.symmetric(horizontal: p), child: title!),
          ),
          size(),
          divider ?? const Divider(height: 0),
          size(4),
        ],
      );
    }

    Widget childChild() {
      if (child == null) return const SizedBox();

      Widget res = AnimatedSize(
        alignment: Alignment.topCenter,
        curve: animationCurve,
        duration: duration,
        child: Container(
          constraints: BoxConstraints(maxWidth: maxWidth),
          margin: EdgeInsets.only(top: p / 4, bottom: p / 4),
          padding: EdgeInsets.symmetric(horizontal: p),
          child: child,
        ),
      );

      if (noScrollingChild) return Flexible(child: res);

      return Flexible(
        child: SingleChildScrollView(
          controller: childScrollController,
          child: res,
        ),
      );
    }

    Widget footerChild() {
      if (footer == null) return const SizedBox();
      return Container(
        padding: EdgeInsets.only(left: p, right: p, top: p / 4),
        alignment: Alignment.centerRight,
        child: footer,
      );
    }

    double leftPadding() =>
        (landscape ? (showPadding ? p : (mainWindowMaxPadding ?? p * 4)) : p);
    double rightPadding() =>
        (landscape ? (showPadding ? p : (mainWindowMaxPadding ?? p * 4)) : p);
    double topPadding() =>
        (!landscape ? (showPadding ? p : (mainWindowMaxPadding ?? p * 4)) : p);
    double bottomPadding() =>
        (!landscape ? (showPadding ? p : (mainWindowMaxPadding ?? p * 4)) : p);

    bool isResponsive() {
      if (!_fullScreenMode) return true;
      double t = responsiveMinSize ?? minS / 1.5;
      return m.width < t || m.height < t;
    }

    // Space between the window and the screen edges (full screen mode only).
    EdgeInsetsGeometry windowMargin() =>
        EdgeInsets.all(p * intend).add(mainWindowPadding ??
            EdgeInsets.only(
                left: leftPadding(),
                right: rightPadding(),
                top: topPadding(),
                bottom: bottomPadding()));

    Widget windowContent() {
      return Stack(
        clipBehavior: Clip.none,
        children: [
          Material(
            elevation: windowElevation ??
                theme.dialogTheme.elevation ??
                theme.buttonTheme.height / 2,
            clipBehavior: Clip.antiAlias,
            surfaceTintColor: Colors.transparent,
            // color: theme.colorScheme.background,
            color: Colors.transparent,
            borderRadius: borderRadius ??
                BorderRadius.circular(theme.buttonTheme.height / 2),
            child: Container(
              padding: EdgeInsets.symmetric(vertical: p),
              decoration: BoxDecoration(
                  color: backgroundColor ??
                      (material3
                          ? theme.dialogTheme.backgroundColor ??
                              theme.colorScheme.surface
                          : theme.canvasColor)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  animatedSize2(titleChild()),
                  Flexible(
                    child: DefaultTextStyle(
                      textAlign: defaultTextAlign,
                      style: defaultTextStyle ??
                          theme.dialogTheme.contentTextStyle ??
                          theme.textTheme.titleSmall?.copyWith(color: fc) ??
                          TextStyle(
                              color: fontColor ?? theme.colorScheme.onSurface),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          childChild(),
                          animatedSize2(footerChild()),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          for (Widget w in overlapChildren) w
        ],
      );
    }

    Widget mainWidget() {
      // The keyboard can switch between the two layouts below. The window
      // keeps its GlobalKey, so it is moved, not rebuilt: text fields keep
      // their focus and the child keeps its state.
      return _KeepWindow(builder: (Widget Function(Widget) keep) {
        final Widget window = keep(ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight, maxWidth: maxWidth),
          child: windowContent(),
        ));

        // Widget mode or a very small screen: scaled down to fit.
        if (isResponsive()) {
          return FittedBox(
            child: !_fullScreenMode
                ? window
                : Padding(padding: windowMargin(), child: window),
          );
        }

        // Laid out at its real size within the free space. No scaling and
        // no size tween, so it follows the keyboard frame by frame. Content
        // size changes still animate (AnimatedSize).
        return Padding(padding: windowMargin(), child: window);
      });
    }

    if (!_fullScreenMode) return mainWidget();

    return Align(
      alignment: mainWindowAlignment,
      child: mainWidget(),
    );
  }
}

/// Holds one [GlobalKey] for the window, so it keeps its state when the
/// layout around it changes.
class _KeepWindow extends StatefulWidget {
  const _KeepWindow({required this.builder});

  final Widget Function(Widget Function(Widget child) keep) builder;

  @override
  State<_KeepWindow> createState() => _KeepWindowState();
}

class _KeepWindowState extends State<_KeepWindow> {
  final GlobalKey _windowKey = GlobalKey();

  @override
  Widget build(BuildContext context) => widget
      .builder((Widget child) => KeyedSubtree(key: _windowKey, child: child));
}
