import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:app2_unit_converter/main.dart';

void main() {
  testWidgets('converts 25 Celsius to Fahrenheit', (tester) async {
    await tester.pumpWidget(const UnitApp());
    await tester.enterText(find.byType(TextFormField), '25');
    await tester.tap(find.text('Convert'));
    await tester.pump();
    expect(find.text('Result: 77.00'), findsOneWidget);
  });

  testWidgets('rejects an empty value', (tester) async {
    await tester.pumpWidget(const UnitApp());
    await tester.tap(find.text('Convert'));
    await tester.pump();
    expect(find.text('Enter a valid number'), findsOneWidget);
  });

  testWidgets('calculates GPA for one course', (tester) async {
    await tester.pumpWidget(const UnitApp());
    await tester.tap(find.text('CGPA'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(0), 'CSC307');
    await tester.enterText(find.byType(TextFormField).at(1), '3');
    await tester.tap(find.text('Add course'));
    await tester.pump();
    expect(find.text('GPA: 5.00'), findsOneWidget);
  });
}
