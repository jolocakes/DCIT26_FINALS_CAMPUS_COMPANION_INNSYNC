class CommunityProfile {
  const CommunityProfile({
    required this.fullName,
    required this.gender,
    required this.age,
    required this.email,
    required this.phone,
    required this.city,
    required this.country,
    required this.username,
    required this.uuid,
    required this.imageUrl,
  });

  final String fullName;
  final String gender;
  final int age;
  final String email;
  final String phone;
  final String city;
  final String country;
  final String username;
  final String uuid;
  final String imageUrl;

  /// Reads one entry of the randomuser.me `results` list.
  /// Only display fields are copied; login password, salt and hash values are never read.
  factory CommunityProfile.fromJson(Map<String, dynamic> json) {
    final name = _section(json, 'name');
    final location = _section(json, 'location');
    final login = _section(json, 'login');
    final dob = _section(json, 'dob');
    final picture = _section(json, 'picture');

    return CommunityProfile(
      fullName: '${_text(name, 'first')} ${_text(name, 'last')}',
      gender: _text(json, 'gender'),
      age: _integer(dob, 'age'),
      email: _text(json, 'email'),
      phone: _text(json, 'phone'),
      city: _text(location, 'city'),
      country: _text(location, 'country'),
      username: _text(login, 'username'),
      uuid: _text(login, 'uuid'),
      imageUrl: _text(picture, 'large'),
    );
  }

  static Map<String, dynamic> _section(Map<String, dynamic> source, String key) {
    final value = source[key];
    if (value is Map<String, dynamic>) return value;
    throw FormatException('Missing "$key" section.');
  }

  static String _text(Map<String, dynamic> source, String key) {
    final value = source[key];
    if (value is String && value.trim().isNotEmpty) return value.trim();
    throw FormatException('Missing "$key" value.');
  }

  static int _integer(Map<String, dynamic> source, String key) {
    final value = source[key];
    if (value is int) return value;
    throw FormatException('Missing "$key" value.');
  }
}
