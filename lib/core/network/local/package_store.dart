import 'dart:convert';
import 'package:isco_bus/core/network/local/cashe_helper.dart';

class SubscribedPackage {
  const SubscribedPackage({required this.term, required this.seat, required this.method, required this.start});
  final int term; 
  final String seat;
  final int method; 
  final DateTime start;

  DateTime get end => start.add(Duration(days: term == 2 ? 60 : 120));

  Map<String, dynamic> toJson() => {'term': term, 'seat': seat, 'method': method, 'start': start.toIso8601String()};

  factory SubscribedPackage.fromJson(Map<String, dynamic> json) => SubscribedPackage(
        term: json['term'],
        seat: json['seat'],
        method: json['method'],
        start: DateTime.parse(json['start']),
      );
}

class PackageStore {
  static String get _key {
    final raw = CacheHelper.getCacheData(key: 'profile');
    final profile = raw is String ? jsonDecode(raw) : const {};
    return 'packages:${profile['email'] ?? profile['phone'] ?? profile['name'] ?? ''}';
  }

  static List<SubscribedPackage> all() {
    final raw = CacheHelper.getCacheData(key: _key) ?? CacheHelper.getCacheData(key: 'packages');
    if (raw is! String) return [];
    return [for (final item in jsonDecode(raw)) SubscribedPackage.fromJson(item)];
  }

  static Future<void> add(SubscribedPackage package) async {
    final list = [...all().where((p) => p.term != package.term), package];
    await CacheHelper.saveCacheData(key: _key, value: jsonEncode([for (final p in list) p.toJson()]));
  }
}
