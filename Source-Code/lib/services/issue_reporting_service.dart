import 'dart:convert';
import 'dart:math';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/village_issue.dart';

class IssueReportingService {
  IssueReportingService._();

  static final IssueReportingService instance = IssueReportingService._();

  static const _storageKey = 'gramvia_village_issues_v1';

  static const List<String> wards = [
    'Ward 1',
    'Ward 2',
    'Ward 3',
    'Ward 4',
    'Ward 5',
    'Ward 6',
  ];

  static const List<String> photoPresets = [
    'road_damage_photo.jpg',
    'water_leak_photo.jpg',
    'drainage_block_photo.jpg',
    'streetlight_out_photo.jpg',
    'garbage_pile_photo.jpg',
    'infrastructure_photo.jpg',
  ];

  String generateReferenceId([DateTime? now]) {
    final date = now ?? DateTime.now();
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    final suffix = (1000 + Random().nextInt(9000)).toString();
    return 'GRM-$y$m$d-$suffix';
  }

  String simulateGpsCoordinates(String ward) {
    final wardIndex = wards.indexOf(ward);
    final offset = wardIndex >= 0 ? wardIndex * 0.0021 : 0.0;
    final lat = (12.9716 + offset).toStringAsFixed(5);
    final lng = (77.5946 + offset * 0.8).toStringAsFixed(5);
    return '$lat, $lng';
  }

  Future<List<VillageIssue>> loadIssues() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((item) => VillageIssue.fromJson(item as Map<String, dynamic>))
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveIssues(List<VillageIssue> issues) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(issues.map((i) => i.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }
}
