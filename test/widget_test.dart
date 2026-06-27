import 'package:flutter_test/flutter_test.dart';
import 'package:my_calculator_app/main.dart';

void main() {
  testWidgets('Calculator basic addition test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CalculatorApp());

    // Verify that our initial result is 0.
    expect(find.text('0'), findsOneWidget);

    // Tap '1'
    await tester.tap(find.text('1'));
    await tester.pump();

    // Tap '+'
    await tester.tap(find.text('+'));
    await tester.pump();

    // Tap '2'
    await tester.tap(find.text('2'));
    await tester.pump();

    // Verify live result shows '3'
    expect(find.text('3'), findsOneWidget);

    // Tap '='
    await tester.tap(find.text('='));
    await tester.pump();

    // Verify final result is '3' in the main display (where userInput was)
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('Calculator clear test', (WidgetTester tester) async {
    await tester.pumpWidget(const CalculatorApp());

    // Tap '5'
    await tester.tap(find.text('5'));
    await tester.pump();

    // Tap 'AC'
    await tester.tap(find.text('AC'));
    await tester.pump();

    // Verify result is reset to '0'
    expect(find.text('0'), findsOneWidget);
  });
}
