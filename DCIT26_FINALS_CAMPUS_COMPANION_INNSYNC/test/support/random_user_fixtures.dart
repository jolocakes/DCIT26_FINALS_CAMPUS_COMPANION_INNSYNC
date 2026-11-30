import 'dart:convert';

import 'package:http/http.dart' as http;

/// Wraps a JSON body as UTF-8 bytes, the same way randomuser.me sends it.
http.Response jsonResponse(String body, {int status = 200}) {
  return http.Response.bytes(
    utf8.encode(body),
    status,
    headers: {'content-type': 'application/json; charset=utf-8'},
  );
}

/// Builds a randomuser.me style response. The login section deliberately includes
/// password, salt and hash values, which the app must never read, show or store.
String randomUserResponse({
  String first = 'Marvin',
  String last = 'Rørvik',
  String email = 'marvin.rorvik@example.com',
  String username = 'bigdog598',
  String uuid = '9b074d93-5337-401c-8812-869f3a50bfae',
}) {
  return jsonEncode({
    'results': [
      {
        'gender': 'male',
        'name': {'title': 'Mr', 'first': first, 'last': last},
        'location': {
          'street': {'number': 4547, 'name': 'Gisles vei'},
          'city': 'Tomteråsen',
          'state': 'Oslo',
          'country': 'Norway',
          'postcode': '3196',
        },
        'email': email,
        'login': {
          'uuid': uuid,
          'username': username,
          'password': 'lefty',
          'salt': 'vopCbfWU',
          'md5': 'a9ff74ef93caa166926d8088fd3d1543',
          'sha1': '1dc450e32a9e392a136fcfd2c3654ac7017c4651',
          'sha256': '6fc7b8e60930aa55976a4b42d68622560e81c4581c8475957911890a3e25d1b8',
        },
        'dob': {'date': '1968-11-20T11:54:52.276Z', 'age': 58},
        'phone': '36306969',
        'picture': {
          'large': 'https://randomuser.me/api/portraits/men/95.jpg',
          'medium': 'https://randomuser.me/api/portraits/med/men/95.jpg',
          'thumbnail': 'https://randomuser.me/api/portraits/thumb/men/95.jpg',
        },
      },
    ],
    'info': {'seed': 'b22d1d9db91d6ac7', 'results': 1, 'page': 1, 'version': '1.4'},
  });
}
