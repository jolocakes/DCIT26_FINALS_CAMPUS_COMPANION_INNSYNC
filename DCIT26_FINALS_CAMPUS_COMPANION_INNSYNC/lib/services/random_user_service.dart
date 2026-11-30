import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/community_profile.dart';

class ProfileLoadException implements Exception {
  const ProfileLoadException(this.message);

  final String message;

  @override
  String toString() => message;
}

class RandomUserService {
  RandomUserService({
    http.Client? client,
    this.timeout = const Duration(seconds: 10),
  }) : _client = client ?? http.Client();

  static final Uri endpoint = Uri.parse('https://randomuser.me/api');

  final http.Client _client;
  final Duration timeout;

  Future<CommunityProfile> fetchProfile() async {
    final http.Response response;
    try {
      response = await _client.get(endpoint).timeout(timeout);
    } on TimeoutException {
      throw const ProfileLoadException(
        'The server took too long to respond. Please try again.',
      );
    } on Exception {
      throw const ProfileLoadException(
        'Network error. Check your internet connection and try again.',
      );
    }

    if (response.statusCode != 200) {
      throw ProfileLoadException(
        'The server returned an error (HTTP ${response.statusCode}). Please try again.',
      );
    }

    try {
      final decoded = jsonDecode(utf8.decode(response.bodyBytes));
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Response is not a JSON object.');
      }
      final results = decoded['results'];
      if (results is! List || results.isEmpty) {
        throw const FormatException('No profile results.');
      }
      final first = results.first;
      if (first is! Map<String, dynamic>) {
        throw const FormatException('Profile entry is not a JSON object.');
      }
      return CommunityProfile.fromJson(first);
    } on FormatException {
      throw const ProfileLoadException(
        'The profile data was empty or invalid. Please try again.',
      );
    }
  }

  void close() => _client.close();
}
