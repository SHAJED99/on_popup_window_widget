## 0.0.1

- on_popup_window_widget launched.

## 0.0.2

- Documentation updated.

## 0.0.3

- useMaterial3, fontColor parameters are added

## 0.0.4

- Default text color nature is changed

## 0.0.5

- childScrollController parameters is added.

## 0.0.6

- intend parameters is added.

## 0.0.7

- Integrated responsive UI.
- animationCurve, responsiveMinSize, backgroundColor parameter is added.

## 0.0.8

- Refactor color property.

## 0.0.9

- noScrollingChild parameter is added.

## 0.0.10

- Refactor noScrollingChild property.

## 0.0.11

- Refactor OnPopupWindowWidget.widgetMode size problem.

## 0.0.12

- Refactor Main window alignment problem.

## 0.0.13

- Refactor Background Color.

## 0.0.14

- Now this can be use in BottomSheet.

## 0.1.0

- Smooth keyboard: the window follows the keyboard frame by frame instead of
  tweening its size. Content size changes still animate. Text fields keep
  their focus when the keyboard opens.
- Visible changes:
  - On normal screens the window is no longer scaled down by a `FittedBox`:
    text and buttons show at their real size (slightly larger on phones).
    Small screens and `widgetMode` still scale to fit.
  - `mainWindowAlignment` now moves the window itself (before, the window
    filled the free space and its content stayed near the centre).
  - `mainWindowPadding` and `intend` now set the real space around the
    window.
- Needs Flutter 3.10 or newer (it already used `MediaQuery.orientationOf`).

## 0.1.1

- Example: the app's `Scaffold` sits inside the safe area, so the
  BottomSheet example ends above the system navigation bar.
- Added widget tests (layout, alignment, padding, `widgetMode`, and focus
  kept while the keyboard opens). No change to the widget itself.

## 0.1.2

- No analyzer notices on Flutter 3.50: `inverseCanvasColor` no longer uses the
  deprecated `Color.red/green/blue/opacity`, and the `flutter/material.dart`
  import stays (with its notice silenced) so the popup keeps working inside
  apps that use `flutter/material.dart`. Switching to `material_ui` would make
  it a separate Material library those apps' `Theme` and `TextField` don't see.
- Still supports Flutter 3.10 and later.

## 0.2.0

- Added `OnPopupWindowDefaultValues`: app-wide default values for the popup,
  set once (for example in `main()`). A value passed to the widget still wins;
  when neither is set, the built-in default applies. `reset()` clears them.
- `mainWindowAlignment`, `defaultTextAlign`, `duration`, `animationCurve` and
  `noScrollingChild` are now nullable with no constructor default, so a global
  default can apply. Their built-in values are unchanged, and code that passes
  them keeps working. Only code that reads these fields from a widget sees the
  new nullable types.
- Added `maxWindowWidth` and `maxWindowHeight`: a max window size that is the
  same in both orientations. When set, they override the width and height
  that `biggerMaxSize` and `smallerMaxSize` give by orientation. Both also
  have global defaults.
