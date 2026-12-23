// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// App-wide default values for [OnPopupWindowWidget].
///
/// Set them once, for example in `main()`, before the first popup is shown:
///
/// ```dart
/// OnPopupWindowDefaultValues.backgroundColor = Colors.black87;
/// OnPopupWindowDefaultValues.duration = const Duration(milliseconds: 300);
/// ```
///
/// A value passed to the widget wins over the value set here. When neither is
/// set, the widget uses its built-in default (mostly taken from the [Theme]).
///
/// Values that belong to one popup (`child`, `title`, `footer`,
/// `childScrollController`, `overlapChildren`, `intend`) have no global
/// default.
class OnPopupWindowDefaultValues {
  OnPopupWindowDefaultValues._();

  /// Popup window alignment on the screen. Built-in: [Alignment.center].
  static AlignmentGeometry? mainWindowAlignment;

  /// Built-in: `BorderRadius.circular(theme.buttonTheme.height / 2)`.
  static BorderRadiusGeometry? borderRadius;

  /// Built-in: `theme.buttonTheme.height / 2`.
  static double? contentPadding;

  /// Built-in: `theme.appBarTheme.centerTitle ?? false`.
  static bool? centerTitle;

  /// Child and footer text style. Built-in: from `theme.dialogTheme` or
  /// `theme.textTheme.titleSmall`.
  static TextStyle? defaultTextStyle;

  /// Child and footer text align. Built-in: [TextAlign.center].
  static TextAlign? defaultTextAlign;

  /// Size-change animation duration. Built-in: 500 milliseconds.
  static Duration? duration;

  /// Popup window padding from the screen edges.
  static EdgeInsetsGeometry? mainWindowPadding;

  /// Max popup window padding from the screen edges.
  /// Built-in: `contentPadding * 4`.
  static double? mainWindowMaxPadding;

  /// Window smaller max size. Built-in: `theme.buttonTheme.height * 10`.
  static double? smallerMaxSize;

  /// Window bigger max size. Built-in: `theme.buttonTheme.height * 15`.
  static double? biggerMaxSize;

  /// Max window width in both orientations. Built-in: null, so
  /// [biggerMaxSize] or [smallerMaxSize] sets it by orientation.
  static double? maxWindowWidth;

  /// Max window height in both orientations. Built-in: null, so
  /// [biggerMaxSize] or [smallerMaxSize] sets it by orientation.
  static double? maxWindowHeight;

  /// Divider under the title. Built-in: `Divider(height: 0)`.
  static Widget? divider;

  /// Supported device orientation. Built-in: null, both orientations.
  static Orientation? supportedOrientation;

  /// Built-in: from `theme.dialogTheme` or `theme.textTheme.titleMedium`.
  static TextStyle? titleTextStyle;

  /// Built-in: `theme.dialogTheme.elevation ?? theme.buttonTheme.height / 2`.
  static double? windowElevation;

  /// Built-in: `theme.useMaterial3`.
  static bool? useMaterial3;

  /// Default font color. Built-in: from the theme.
  static Color? fontColor;

  /// Built-in: [Curves.easeInOut].
  static Curve? animationCurve;

  /// Min size for the responsive behaviour. Built-in: `smallerMaxSize / 1.5`.
  static double? responsiveMinSize;

  /// Built-in: `theme.dialogTheme.backgroundColor ?? theme.colorScheme.surface`
  /// on Material 3, `theme.canvasColor` otherwise.
  static Color? backgroundColor;

  /// Child will not scroll. Built-in: false.
  static bool? noScrollingChild;

  /// Sets every value back to null, so the built-in defaults apply again.
  static void reset() {
    mainWindowAlignment = null;
    borderRadius = null;
    contentPadding = null;
    centerTitle = null;
    defaultTextStyle = null;
    defaultTextAlign = null;
    duration = null;
    mainWindowPadding = null;
    mainWindowMaxPadding = null;
    smallerMaxSize = null;
    biggerMaxSize = null;
    maxWindowWidth = null;
    maxWindowHeight = null;
    divider = null;
    supportedOrientation = null;
    titleTextStyle = null;
    windowElevation = null;
    useMaterial3 = null;
    fontColor = null;
    animationCurve = null;
    responsiveMinSize = null;
    backgroundColor = null;
    noScrollingChild = null;
  }
}
