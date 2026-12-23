import 'package:flutter_test/flutter_test.dart';

import 'package:example/main.dart';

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
}
