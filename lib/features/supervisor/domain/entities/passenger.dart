import 'dart:convert';
import 'package:isco_bus/core/network/local/cashe_helper.dart';
import 'package:isco_bus/core/network/local/package_store.dart';

class Passenger {
  const Passenger(this.data);

  final Map<String, String> data;

  static const _prefix = 'ISCOBUS1:';
  static const _imageKeys = ['photo', 'card'];

  String operator [](String key) => data[key] ?? '';

  String get id => this['id'];
  String get name => this['name'];

  String get code => '${id.codeUnits.fold(7, (h, c) => (h * 31 + c) % 900000) + 100000}';

  factory Passenger.current() {
    final raw = CacheHelper.getCacheData(key: 'profile');
    final profile = raw is String ? Map<String, String>.from(jsonDecode(raw)) : <String, String>{};
    final email = profile['email'] ?? '';
    final name = profile['name'] ?? (email.isEmpty ? 'ISCO BUS' : email.split('@').first);

    var days = 0;
    for (final package in PackageStore.all()) {
      final left = (package.end.difference(DateTime.now()).inHours / 24).ceil();
      if (left > days) days = left;
    }

    return Passenger({
      'id': email.isNotEmpty ? email : profile['phone'] ?? name,
      'name': name,
      'email': email,
      'accountType': profile['accountType'] ?? 'Student',
      'university': profile['university'] ?? '',
      'year': profile['year'] ?? '',
      'city': profile['city'] ?? '',
      'place': profile['street']?.isNotEmpty == true ? profile['street']! : profile['line'] ?? '',
      'remainingDays': '$days',
      for (final key in _imageKeys)
        if (profile[key] != null) key: profile[key]!,
    });
  }

  String toQr() {
    final fields = {...data}..removeWhere((key, _) => _imageKeys.contains(key));
    return '$_prefix${base64Url.encode(utf8.encode(jsonEncode(fields)))}';
  }

  static Passenger? fromQr(String raw) {
    if (!raw.startsWith(_prefix)) return null;
    try {
      final json = jsonDecode(utf8.decode(base64Url.decode(raw.substring(_prefix.length))));
      final passenger = Passenger(Map<String, String>.from(json));
      return passenger.id.isEmpty ? null : passenger;
    } catch (_) {
      return null;
    }
  }
}
