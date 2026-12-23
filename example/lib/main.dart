import 'package:flutter/foundation.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:on_popup_window_widget/on_popup_window_widget.dart';
import 'package:on_process_button_widget/on_process_button_widget.dart';

void main(List<String> args) {
  setPopupDefaults();
  runApp(const MyApp());
}

/// App-wide defaults: every popup in this app uses them unless it passes its
/// own value. Set them before the first popup is shown.
void setPopupDefaults() {
  OnPopupWindowDefaultValues.centerTitle = true;
  OnPopupWindowDefaultValues.borderRadius = BorderRadius.circular(32);
  OnPopupWindowDefaultValues.duration = const Duration(milliseconds: 300);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const double h = 48;

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue, brightness: Brightness.light),
          buttonTheme: const ButtonThemeData(height: h)),
      darkTheme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.blue, brightness: Brightness.dark),
          buttonTheme: const ButtonThemeData(height: h)),
      themeMode: ThemeMode.light,
      // themeMode: ThemeMode.dark,
      // The whole Scaffold sits above the system navigation bar, so its bottom
      // sheets (showBottomSheet) end at the safe area instead of running
      // under the bar. The colour fills the area behind the bar.
      home: ColoredBox(
        color: Colors.amber,
        child: SafeArea(
          top: false,
          child: Scaffold(
            backgroundColor: Colors.amber,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 0),
                child: Center(
                  child: MainWidget(),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MainWidget extends StatelessWidget {
  MainWidget({super.key});

  final List<String> lan = [
    "Bangle",
    "English",
    "Spanish",
    "French",
    "German",
    "Chinese",
    "Hindi",
    "Arabic",
    "Russian",
    "Portuguese",
    "Japanese",
    "Italian",
  ];

  List<Widget> children(BuildContext context) {
    List<Widget> res = lan
        .map(
          (e) => OnProcessButtonWidget(
            margin: const EdgeInsets.symmetric(vertical: 4),
            child: Text(e),
          ),
        )
        .toList();

    return res + res;
  }

  Future<void> showCustomDialog(BuildContext context, int intend) {
    return showDialog(
      context: context,
      builder: (context) => OnPopupWindowWidget(
        biggerMaxSize: 1000,
        intend: intend,
        title: const Text("Please select your Language"),
        footer: Container(
          color: Colors.red,
          child: Column(
            children: [
              OnProcessButtonWidget(
                // expanded: false,
                onTap: () async {
                  await showCustomDialog(context, intend + 1);
                  return;
                },
                child: const Text("Okay Okay Okay"),
              ),
              TextFormField(),
            ],
          ),
        ),
        overlapChildren: [
          Positioned(
            right: -10,
            top: -10,
            child: OnProcessButtonWidget(
              contentPadding: EdgeInsets.zero,
              onDone: (_) {
                if (kDebugMode) print("Tap Tap");
              },
              child: const Icon(Icons.cancel, color: Colors.white),
            ),
          ),
        ],
        child: Container(
          // color: Colors.green,
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.start,
            children: children(context),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          //! Responsive
          OnProcessButtonWidget(
            expanded: false,
            onTap: () => showDialog(
              context: context,
              builder: (context) => OnPopupWindowWidget(
                biggerMaxSize: 1000,
                title: const Text("Please select your Language"),
                footer: const OnProcessButtonWidget(
                    expanded: false, child: Text("Okay")),
                // child: Column(children: children(context)),
                child: Column(
                  children: [
                    Container(
                      height: 100,
                      color: Colors.amber,
                    ),
                    TextFormField(),
                  ],
                ),
              ),
            ),
            child: const Text("Press here"),
          ),

          //! Overlay Widget
          OnProcessButtonWidget(
            expanded: false,
            onTap: () async {
              await showCustomDialog(context, 1);
              return;
            },
            child: const Text("Overlay Widget"),
          ),

          //! Widget Mode
          OnProcessButtonWidget(
            expanded: false,
            onTap: () => showDialog(
              context: context,
              builder: (context) => Center(
                child: Container(
                  // color: Colors.amber,
                  child: OnPopupWindowWidget.widgetMode(
                    title: const Text("Please select your Language"),
                    footer: const OnProcessButtonWidget(
                        expanded: false, child: Text("Okay")),
                    overlapChildren: [
                      Positioned(
                        right: -10,
                        top: -10,
                        child: OnProcessButtonWidget(
                          contentPadding: EdgeInsets.zero,
                          onDone: (isSuccess) =>
                              print("________________________________________"),
                          child: const Icon(Icons.cancel, color: Colors.white),
                        ),
                      ),
                    ],
                    child: Column(children: children(context)),
                  ),
                ),
              ),
            ),
            child: const Text("Widget Mode"),
          ),
          // OnPopupWindowWidget.widgetMode(
          //   title: const Text("Please select your Language"),
          //   footer: const OnProcessButtonWidget(
          //       expanded: false, child: Text("Okay")),
          //   overlapChildren: const [
          //     Positioned(
          //       right: -10,
          //       top: -10,
          //       child: OnProcessButtonWidget(
          //         contentPadding: EdgeInsets.zero,
          //         child: Icon(Icons.cancel, color: Colors.white),
          //       ),
          //     ),
          //   ],
          //   child: Column(children: children(context)),
          // ),

          //! Global defaults
          OnProcessButtonWidget(
            expanded: false,
            onTap: () => showDialog(
              context: context,
              // No style passed: the centered title and round corners come
              // from setPopupDefaults().
              builder: (context) => const OnPopupWindowWidget(
                title: Text("Global defaults"),
                footer:
                    OnProcessButtonWidget(expanded: false, child: Text("Okay")),
                child: Text("This popup sets no style of its own. Its "
                    "centered title and round corners come from "
                    "OnPopupWindowDefaultValues, set once in main()."),
              ),
            ),
            child: const Text("Global defaults"),
          ),

          //! Widget value wins over the global default
          OnProcessButtonWidget(
            expanded: false,
            onTap: () => showDialog(
              context: context,
              builder: (context) => const OnPopupWindowWidget(
                centerTitle: false,
                borderRadius: BorderRadius.zero,
                title: Text("Widget value wins"),
                footer:
                    OnProcessButtonWidget(expanded: false, child: Text("Okay")),
                child: Text("This popup passes centerTitle: false and "
                    "borderRadius: BorderRadius.zero, so it ignores the "
                    "global defaults for those two."),
              ),
            ),
            child: const Text("Widget value wins"),
          ),

          OnProcessButtonWidget(
            onTap: () {
              showBottomSheet(
                context: context,
                // backgroundColor: Colors.transparent,
                enableDrag: true,
                showDragHandle: true,
                builder: (context) {
                  return OnPopupWindowWidget.widgetMode(
                    windowElevation: 0,
                    backgroundColor: Colors.transparent,
                    intend: 0,
                    title: const Text("Please select your Language"),
                    footer: const OnProcessButtonWidget(
                        expanded: false, child: Text("Okay")),
                    // overlapChildren: const [
                    //   Positioned(
                    //     right: -10,
                    //     top: -10,
                    //     child: OnProcessButtonWidget(
                    //       contentPadding: EdgeInsets.zero,
                    //       child: Icon(Icons.cancel, color: Colors.white),
                    //     ),
                    //   ),
                    // ],
                    child: Column(children: children(context)),
                  );
                },
              );
              return null;
            },
            child: const Text('BottomSheet'),
          )
        ],
      ),
    );
  }
}
