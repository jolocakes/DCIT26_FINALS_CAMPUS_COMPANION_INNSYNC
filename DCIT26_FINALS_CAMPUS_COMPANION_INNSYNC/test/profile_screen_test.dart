import 'package:campus_companion/screens/profile_detail_screen.dart';
import 'package:campus_companion/screens/profile_screen.dart';
import 'package:campus_companion/widgets/profile_avatar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';

import 'support/random_user_fixtures.dart';

void main() {
  testWidgets('shows a loading state, then the profile image and full name',
      (tester) async {
    final client = MockClient((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 300));
      return jsonResponse(randomUserResponse());
    });
    await tester.pumpWidget(MaterialApp(home: ProfileScreen(client: client)));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Loading a generated profile...'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.byType(ProfileAvatar), findsOneWidget);
    expect(find.text('Marvin Rørvik'), findsOneWidget);
  });

  testWidgets('shows a readable error with a retry action', (tester) async {
    var requests = 0;
    final client = MockClient((_) async {
      requests++;
      if (requests == 1) return http.Response('Service unavailable', 503);
      return jsonResponse(randomUserResponse(first: 'Ana', last: 'Cruz'));
    });
    await tester.pumpWidget(MaterialApp(home: ProfileScreen(client: client)));
    await tester.pump();
    await tester.pump();

    expect(find.textContaining('HTTP 503'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);

    await tester.tap(find.text('Try again'));
    await tester.pump();
    await tester.pump();

    expect(find.text('Ana Cruz'), findsOneWidget);
    expect(requests, 2);
  });

  testWidgets('refresh requests another generated profile', (tester) async {
    const names = [
      ['Ana', 'Cruz'],
      ['Ben', 'Lee'],
    ];
    var requests = 0;
    final client = MockClient((_) async {
      final name = names[requests % names.length];
      requests++;
      return jsonResponse(randomUserResponse(first: name[0], last: name[1]));
    });
    await tester.pumpWidget(MaterialApp(home: ProfileScreen(client: client)));
    await tester.pump();
    await tester.pump();
    expect(find.text('Ana Cruz'), findsOneWidget);

    await tester.tap(find.byTooltip('Refresh'));
    await tester.pump();
    await tester.pump();

    expect(find.text('Ben Lee'), findsOneWidget);
    expect(requests, 2);
  });

  testWidgets('tapping the profile card opens the detail view', (tester) async {
    final client = MockClient((_) async => jsonResponse(randomUserResponse()));
    await tester.pumpWidget(MaterialApp(home: ProfileScreen(client: client)));
    await tester.pump();
    await tester.pump();

    await tester.tap(find.text('Marvin Rørvik'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(ProfileDetailScreen), findsOneWidget);
  });

  testWidgets('tapping the profile image opens detail with safe fields only',
      (tester) async {
    final client = MockClient((_) async => jsonResponse(randomUserResponse()));
    await tester.pumpWidget(MaterialApp(home: ProfileScreen(client: client)));
    await tester.pump();
    await tester.pump();

    await tester.tap(find.byType(ProfileAvatar));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(ProfileDetailScreen), findsOneWidget);
    expect(find.text('marvin.rorvik@example.com'), findsOneWidget);
    expect(find.text('36306969'), findsOneWidget);
    expect(find.text('Tomteråsen'), findsOneWidget);
    expect(find.text('Norway'), findsOneWidget);
    expect(find.text('bigdog598'), findsOneWidget);
    expect(find.text('9b074d93-5337-401c-8812-869f3a50bfae'), findsOneWidget);

    expect(find.text('lefty'), findsNothing);
    expect(find.text('vopCbfWU'), findsNothing);
    expect(find.textContaining('a9ff74ef93caa166926d8088fd3d1543'), findsNothing);
  });
}
