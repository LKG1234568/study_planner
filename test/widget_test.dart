import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:study_planner/main.dart';

void main() {
  testWidgets('Phase 1 displays the sample study sessions', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('My Study Planner'), findsOneWidget);
    expect(find.text('Advance Mobile Application'), findsNWidgets(3));
    expect(find.text('object and class during 3 hours'), findsOneWidget);
    expect(find.text('inheritance and encapsulation during 3 hours'), findsOneWidget);
    expect(find.text('Abstraction and polymorphism during 3 hours'), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });
}
