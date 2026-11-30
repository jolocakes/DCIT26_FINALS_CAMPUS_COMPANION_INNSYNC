import 'dart:convert';

import 'package:campus_companion/services/random_user_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'support/random_user_fixtures.dart';

void main() {
  group('RandomUserService', () {
    test('parses display fields from a successful response', () async {
      late http.Request sentRequest;
      final service = RandomUserService(
        client: MockClient((request) async {
          sentRequest = request;
          return jsonResponse(randomUserResponse());
        }),
      );

      final profile = await service.fetchProfile();

      expect(sentRequest.url, RandomUserService.endpoint);
      expect(profile.fullName, 'Marvin Rørvik');
      expect(profile.gender, 'male');
      expect(profile.age, 58);
      expect(profile.email, 'marvin.rorvik@example.com');
      expect(profile.phone, '36306969');
      expect(profile.city, 'Tomteråsen');
      expect(profile.country, 'Norway');
      expect(profile.username, 'bigdog598');
      expect(profile.uuid, '9b074d93-5337-401c-8812-869f3a50bfae');
      expect(profile.imageUrl, 'https://randomuser.me/api/portraits/men/95.jpg');
    });

    test('reports an unsuccessful HTTP status', () async {
      final service = RandomUserService(
        client: MockClient((_) async => jsonResponse('{}', status: 503)),
      );

      await expectLater(
        service.fetchProfile(),
        throwsA(
          isA<ProfileLoadException>()
              .having((e) => e.message, 'message', contains('HTTP 503')),
        ),
      );
    });

    test('reports an empty results list', () async {
      final service = RandomUserService(
        client: MockClient((_) async => jsonResponse('{"results": [], "info": {}}')),
      );

      await expectLater(
        service.fetchProfile(),
        throwsA(
          isA<ProfileLoadException>()
              .having((e) => e.message, 'message', contains('empty or invalid')),
        ),
      );
    });

    test('reports a body that is not JSON', () async {
      final service = RandomUserService(
        client: MockClient((_) async => jsonResponse('<html>Gateway error</html>')),
      );

      await expectLater(
        service.fetchProfile(),
        throwsA(
          isA<ProfileLoadException>()
              .having((e) => e.message, 'message', contains('empty or invalid')),
        ),
      );
    });

    test('reports a profile that is missing required fields', () async {
      final body = jsonEncode({
        'results': [
          {'name': {'first': 'Ana'}},
        ],
      });
      final service = RandomUserService(
        client: MockClient((_) async => jsonResponse(body)),
      );

      await expectLater(
        service.fetchProfile(),
        throwsA(
          isA<ProfileLoadException>()
              .having((e) => e.message, 'message', contains('empty or invalid')),
        ),
      );
    });

    test('reports a network failure', () async {
      final service = RandomUserService(
        client: MockClient((_) async => throw http.ClientException('offline')),
      );

      await expectLater(
        service.fetchProfile(),
        throwsA(
          isA<ProfileLoadException>()
              .having((e) => e.message, 'message', contains('Network error')),
        ),
      );
    });

    test('reports a request that takes too long', () async {
      final service = RandomUserService(
        timeout: const Duration(milliseconds: 20),
        client: MockClient((_) async {
          await Future<void>.delayed(const Duration(milliseconds: 200));
          return jsonResponse(randomUserResponse());
        }),
      );

      await expectLater(
        service.fetchProfile(),
        throwsA(
          isA<ProfileLoadException>()
              .having((e) => e.message, 'message', contains('too long')),
        ),
      );
    });
  });
}
