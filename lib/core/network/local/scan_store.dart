import 'dart:convert';
import 'package:isco_bus/core/network/local/cashe_helper.dart';
import 'package:isco_bus/features/supervisor/domain/entities/passenger.dart';

class ScanRecord {
  const ScanRecord({required this.id, required this.time, this.seen = false});
  final String id;
  final DateTime time;

  final bool seen;

  bool get isToday {
    final now = DateTime.now();
    return time.year == now.year && time.month == now.month && time.day == now.day;
  }

  Map<String, dynamic> toJson() => {'id': id, 'time': time.toIso8601String(), 'seen': seen};

  factory ScanRecord.fromJson(Map<String, dynamic> json) => ScanRecord(
        id: json['id'],
        time: DateTime.parse(json['time']),
        seen: json['seen'],
      );
}

class ScanStore {
  static List<ScanRecord> today() {
    final raw = CacheHelper.getCacheData(key: 'scans');
    if (raw is! String) return [];
    return [
      for (final item in jsonDecode(raw)) ScanRecord.fromJson(item),
    ].where((record) => record.isToday).toList();
  }

  static ScanRecord? todayFor(String id) => today().where((r) => r.id == id).firstOrNull;

  static Future<void> add(String id) => _save(ScanRecord(id: id, time: DateTime.now()));

  static Future<void> markSeen(String id) async {
    final record = todayFor(id);
    if (record != null) await _save(ScanRecord(id: id, time: record.time, seen: true));
  }

  static Future<void> _save(ScanRecord record) async {
    final list = [...today().where((r) => r.id != record.id), record];
    await CacheHelper.saveCacheData(key: 'scans', value: jsonEncode([for (final r in list) r.toJson()]));
  }

  static Map<String, dynamic> _passengers() {
    final raw = CacheHelper.getCacheData(key: 'passengers');
    return raw is String ? jsonDecode(raw) : {};
  }

  static Future<void> register(Passenger passenger) async {
    final all = _passengers()..[passenger.code] = passenger.data;
    await CacheHelper.saveCacheData(key: 'passengers', value: jsonEncode(all));
  }

  static Passenger? find(String raw) {
    final scanned = Passenger.fromQr(raw.trim());
    final saved = _passengers()[scanned?.code ?? raw.trim()];
    if (scanned == null) {
      return saved == null ? null : Passenger(Map<String, String>.from(saved));
    }
    return Passenger({if (saved != null) ...Map<String, String>.from(saved), ...scanned.data});
  }
}
