import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:tip_calculator/main.dart';

void main() {
  testWidgets('shows live split calculation for ₹1000, 10%, 4 people', (tester) async {
    await tester.pumpWidget(const TipCalculatorApp());

    await tester.enterText(find.byType(TextField), '1000');
    await tester.pump();

    // Change people from 1 to 4.
    final addButton = find.byIcon(Icons.add_rounded);
    for (var i = 0; i < 3; i++) {
      await tester.tap(addButton);
      await tester.pump();
    }

    expect(find.text('₹275.00'), findsOneWidget);
    expect(find.text('₹100.00'), findsOneWidget);
  });

  testWidgets('empty or invalid bill input remains safe', (tester) async {
    await tester.pumpWidget(const TipCalculatorApp());
    await tester.enterText(find.byType(TextField), '');
    await tester.pump();
    expect(find.text('₹0.00'), findsWidgets);
  });
}
