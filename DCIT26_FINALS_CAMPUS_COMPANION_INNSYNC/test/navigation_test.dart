import 'package:campus_companion/main.dart';
import 'package:campus_companion/screens/home_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';

import 'support/random_user_fixtures.dart';

void main() {
  testWidgets('drawer navigates between Home and About', (tester) async {
    await tester.pumpWidget(const CampusCompanionApp());
    expect(find.text('Campus resources'), findsOneWidget);

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(find.text('Built with'), findsOneWidget);
    expect(find.text('Campus resources'), findsNothing);

    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Campus resources'), findsOneWidget);
    expect(find.text('Built with'), findsNothing);
  });

  testWidgets('Home opens Profile by stack navigation and Back returns to Home',
      (tester) async {
    final client = MockClient((_) async => jsonResponse(randomUserResponse()));
    await tester.pumpWidget(MaterialApp(home: HomeScreen(profileClient: client)));

    await tester.tap(find.text('Community profile'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Marvin Rørvik'), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Campus resources'), findsOneWidget);
  });
}
