import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:study_planner/main.dart';

void main() {
  testWidgets('displays goals and updates statistics for goal actions', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('My Study Planner'), findsOneWidget);
    expect(find.text('My Study Goals'), findsOneWidget);
    expect(find.text('Advance Mobile Application:Objects and Classes'), findsOneWidget);
    expect(find.text('Advance Mobile Application:Inheritance and Encapsulation'), findsOneWidget);
    expect(find.text('Advance Mobile Application:Abstraction and Polymorphism'), findsOneWidget);
    expect(find.text('9'), findsOneWidget);
    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    expect(find.text('Sample Goal'), findsOneWidget);
    expect(find.text('12'), findsOneWidget);
    expect(find.text('4'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(find.text('1'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete).first);
    await tester.pumpAndSettle();
    expect(find.text('Advance Mobile Application:Objects and Classes'), findsNothing);
    expect(find.text('9'), findsOneWidget);
  });

  testWidgets('shows an empty state after deleting every goal', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    for (var index = 0; index < 3; index++) {
      await tester.tap(find.byIcon(Icons.delete).first);
      await tester.pumpAndSettle();
    }

    expect(find.text('No goals, add some!'), findsOneWidget);
    expect(find.text('0'), findsNWidgets(3));
  });
}
