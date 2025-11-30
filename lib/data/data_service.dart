import 'package:flutter/foundation.dart';
import '../domain/models/jadid.dart';
import 'local_loader.dart';

class DataService {
  final LocalLoader _loader;

  DataService({LocalLoader? loader}) : _loader = loader ?? const LocalLoader();

  /// Jadidlar ro‘yxatini yuklash
  Future<List<Jadid>> loadJadids() async {
    try {
      final Map<String, dynamic> map =
          await _loader.loadJsonAs('assets/data/jadidlar.json');

      final list = (map['jadids'] as List<dynamic>?) ?? <dynamic>[];

      return list
          .map((e) => Jadid.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList();
    } catch (e, st) {
      debugPrint('Error loadJadids: $e\n$st');
      return <Jadid>[];
    }
  }

  /// Timeline ma'lumotlari
  Future<List<Map<String, dynamic>>> loadTimeline() async {
    try {
      final List<dynamic> list =
          await _loader.loadJsonAs('assets/data/timeline.json');

      return list
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();
    } catch (e, st) {
      debugPrint('Error loadTimeline: $e\n$st');
      return <Map<String, dynamic>>[];
    }
  }

  /// Asarlar ro‘yxati
  Future<List<Map<String, dynamic>>> loadWorks() async {
    try {
      final Map<String, dynamic> map =
          await _loader.loadJsonAs('assets/data/works.json');

      final list = (map['works'] as List<dynamic>?) ?? <dynamic>[];

      return list
          .map((e) => Map<String, dynamic>.from(e as Map))
          .toList();
    } catch (e, st) {
      debugPrint('Error loadWorks: $e\n$st');
      return <Map<String, dynamic>>[];
    }
  }

  /// Qiziqarli faktlar
  Future<List<dynamic>> loadFacts() async {
    try {
      final List<dynamic> list =
          await _loader.loadJsonAs('assets/data/facts.json');

      return list;
    } catch (e, st) {
      debugPrint('Error loadFacts: $e\n$st');
      return <dynamic>[];
    }
  }
}
