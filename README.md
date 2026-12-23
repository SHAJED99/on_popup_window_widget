
# On Popup Window Widget

An awesome popup widget that fulfills all your demands in dialog.

![App Screenshot](https://raw.githubusercontent.com/SHAJED99/on_popup_window_widget/main/screenshots/1.gif)


## Features

- Material 3 supported
- Responsive 
- Easy to use, No extra support is needed


## Getting Started

To use the `on_popup_window_widget` widget in your project, follow these steps:

- Install the widget according to the instructions on the install page

- Just use this code to add
```dart
showDialog(
  context: context,
  builder: (context) => OnPopupWindowWidget(
    title: const Text("This is the title"),
    footer: const Text("This is the footer"),
    child: const Text("This is the child"),
  ),
),
```

- Want to add a close button at the top-right corner of the window? Just use `overlapChildren` property. You can add as many widgets as you want. It also supports positional widget, so you can place widget anywhere you want.
```dart
showDialog(
  context: context,
  builder: (context) => OnPopupWindowWidget(
    title: const Text("This is the title"),
    footer: const Text("This is the footer"),
    child: const Text("This is the child"),
    overlapChildren: const [
      Positioned(
        right: -10,
        top: -10,
        child: Container(
          width: 50,
          height: 50,
          color: Colors.blue,
          child: Icon(Icons.cancel, color: Colors.white),
        ),
      ),
    ]
  ),
),
```
![App Screenshot](https://raw.githubusercontent.com/SHAJED99/on_popup_window_widget/main/screenshots/2.gif)

- Want to use as a widget, so you can use your Dialog box as your requirment? Just use `OnPopupWindowWidget.widgetMode`.
```dart
OnPopupWindowWidget.widgetMode(
    title: const Text("This is the title"),
    footer: const Text("This is the footer"),
    child: const Text("This is the child"),
),
```

- Want the same look for every popup in your app? Set global defaults once, for example in `main()`, with `OnPopupWindowDefaultValues`. A value passed to the widget still wins over the global one.
```dart
void main() {
  OnPopupWindowDefaultValues.backgroundColor = Colors.black87;
  OnPopupWindowDefaultValues.fontColor = Colors.white;
  OnPopupWindowDefaultValues.duration = const Duration(milliseconds: 300);
  runApp(const MyApp());
}
```


## Global default values

Every field of `OnPopupWindowDefaultValues` is `null` until you set it. For each property the popup uses, in order: the value passed to the widget, then the global default, then the built-in default below. Call `OnPopupWindowDefaultValues.reset()` to clear all of them.

| Property | Type | Built-in default |
| --- | --- | --- |
| `mainWindowAlignment` | `AlignmentGeometry` | `Alignment.center` |
| `borderRadius` | `BorderRadiusGeometry` | `BorderRadius.circular(theme.buttonTheme.height / 2)` |
| `contentPadding` | `double` | `theme.buttonTheme.height / 2` |
| `centerTitle` | `bool` | `theme.appBarTheme.centerTitle ?? false` |
| `defaultTextStyle` | `TextStyle` | `theme.dialogTheme.contentTextStyle`, else `theme.textTheme.titleSmall` |
| `defaultTextAlign` | `TextAlign` | `TextAlign.center` |
| `duration` | `Duration` | `Duration(milliseconds: 500)` |
| `mainWindowPadding` | `EdgeInsetsGeometry` | Worked out from `contentPadding` and the screen size |
| `mainWindowMaxPadding` | `double` | `contentPadding * 4` |
| `smallerMaxSize` | `double` | `theme.buttonTheme.height * 10` |
| `biggerMaxSize` | `double` | `theme.buttonTheme.height * 15` |
| `maxWindowWidth` | `double` | `null` (`biggerMaxSize` in landscape, `smallerMaxSize` in portrait) |
| `maxWindowHeight` | `double` | `null` (`smallerMaxSize` in landscape, `biggerMaxSize` in portrait) |
| `divider` | `Widget` | `Divider(height: 0)` |
| `supportedOrientation` | `Orientation` | `null` (both orientations) |
| `titleTextStyle` | `TextStyle` | `theme.dialogTheme.titleTextStyle`, else bold `theme.textTheme.titleMedium` |
| `windowElevation` | `double` | `theme.dialogTheme.elevation ?? theme.buttonTheme.height / 2` |
| `useMaterial3` | `bool` | `theme.useMaterial3` |
| `fontColor` | `Color` | `theme.colorScheme.onSurface` (Material 3), else the inverse of `theme.canvasColor` |
| `animationCurve` | `Curve` | `Curves.easeInOut` |
| `responsiveMinSize` | `double` | `smallerMaxSize / 1.5` |
| `backgroundColor` | `Color` | `theme.dialogTheme.backgroundColor ?? theme.colorScheme.surface` (Material 3), else `theme.canvasColor` |
| `noScrollingChild` | `bool` | `false` |

`child`, `title`, `footer`, `childScrollController`, `overlapChildren` and `intend` belong to one popup, so they have no global default.


## Screenshots

![App Screenshot](https://raw.githubusercontent.com/SHAJED99/on_popup_window_widget/main/screenshots/1.gif)

![App Screenshot](https://raw.githubusercontent.com/SHAJED99/on_popup_window_widget/main/screenshots/2.gif)

![App Screenshot](https://raw.githubusercontent.com/SHAJED99/on_popup_window_widget/main/screenshots/3.gif)

![App Screenshot](https://raw.githubusercontent.com/SHAJED99/on_popup_window_widget/main/screenshots/4.gif)