import 'package:campus_companion/main.dart';
import 'package:campus_companion/screens/resource_detail_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Finder _inDetail(String text) {
  return find.descendant(
    of: find.byType(ResourceDetailScreen),
    matching: find.text(text),
  );
}

void main() {
  testWidgets('home shows the campus resources in a scrollable list', (tester) async {
    await tester.pumpWidget(const CampusCompanionApp());

    expect(find.byType(ListView), findsOneWidget);
    expect(find.text('Library'), findsOneWidget);
    expect(find.text('Computer Laboratory'), findsOneWidget);
    expect(find.text('Student Services'), findsOneWidget);
  });

  testWidgets('selecting a resource opens its detail with the selected data',
      (tester) async {
    await tester.pumpWidget(const CampusCompanionApp());

    await tester.tap(find.text('Computer Laboratory'));
    await tester.pumpAndSettle();

    expect(find.byType(ResourceDetailScreen), findsOneWidget);
    expect(_inDetail('RES-002'), findsOneWidget);
    expect(_inDetail('Computer Laboratory'), findsOneWidget);
    expect(_inDetail('4.5 / 5.0'), findsOneWidget);
    expect(
      _inDetail(
        'Workstations with Flutter, Android Studio and VS Code for class projects.',
      ),
      findsOneWidget,
    );
    expect(_inDetail('RES-001'), findsNothing);
  });

  testWidgets('each resource opens its own detail page', (tester) async {
    await tester.pumpWidget(const CampusCompanionApp());

    await tester.tap(find.text('Library'));
    await tester.pumpAndSettle();
    expect(_inDetail('RES-001'), findsOneWidget);
    expect(_inDetail('4.7 / 5.0'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Sports Complex'));
    await tester.pumpAndSettle();
    expect(_inDetail('RES-005'), findsOneWidget);
    expect(_inDetail('4.0 / 5.0'), findsOneWidget);
    expect(_inDetail('RES-001'), findsNothing);
  });
}
