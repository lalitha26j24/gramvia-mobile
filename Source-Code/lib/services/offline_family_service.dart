import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/family_offline_models.dart';

class OfflineFamilyService {
  OfflineFamilyService._();

  static final OfflineFamilyService instance = OfflineFamilyService._();

  static const _profilesKey = 'gramvia_family_profiles_v1';
  static const _activeProfileKey = 'gramvia_active_profile_v1';
  static const _offlineItemsKey = 'gramvia_offline_items_v1';
  static const _draftsKey = 'gramvia_draft_complaints_v1';
  static const _lastSyncKey = 'gramvia_last_sync_v1';

  static const List<FamilyMemberProfile> _defaultProfiles = [
    FamilyMemberProfile(
      id: 'self',
      name: 'Primary Member',
      relation: 'Self',
      preferredLanguage: 'English',
    ),
  ];

  static const List<OfflineSavedItem> _defaultOfflineItems = [
    OfflineSavedItem(
      id: 'off-guide-1',
      profileId: 'self',
      title: 'How to Apply for Income Certificate',
      kind: OfflineItemKind.guide,
      summary: 'Step-by-step e-Sevai guide saved for offline reading.',
    ),
    OfflineSavedItem(
      id: 'off-scheme-1',
      title: 'Rainwater Harvesting Subsidy Scheme',
      profileId: 'self',
      kind: OfflineItemKind.scheme,
      summary: 'Eligibility criteria and required documents cached locally.',
    ),
    OfflineSavedItem(
      id: 'off-check-1',
      profileId: 'self',
      title: 'Gram Sabha Visit Checklist',
      kind: OfflineItemKind.checklist,
      summary: 'Carry ID proof, reference IDs, and written questions.',
    ),
  ];

  Future<List<FamilyMemberProfile>> loadProfiles() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_profilesKey);
    if (raw == null || raw.isEmpty) return List.of(_defaultProfiles);
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      final parsed = list
          .map((e) => FamilyMemberProfile.fromJson(e as Map<String, dynamic>))
          .toList();
      return parsed.isEmpty ? List.of(_defaultProfiles) : parsed;
    } catch (_) {
      return List.of(_defaultProfiles);
    }
  }

  Future<void> saveProfiles(List<FamilyMemberProfile> profiles) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _profilesKey,
      jsonEncode(profiles.map((p) => p.toJson()).toList()),
    );
  }

  Future<String> loadActiveProfileId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_activeProfileKey) ?? 'self';
  }

  Future<void> saveActiveProfileId(String id) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_activeProfileKey, id);
  }

  Future<List<OfflineSavedItem>> loadOfflineItems() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_offlineItemsKey);
    if (raw == null || raw.isEmpty) return List.of(_defaultOfflineItems);
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => OfflineSavedItem.fromJson(e as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return List.of(_defaultOfflineItems);
    }
  }

  Future<void> saveOfflineItems(List<OfflineSavedItem> items) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _offlineItemsKey,
      jsonEncode(items.map((i) => i.toJson()).toList()),
    );
  }

  Future<List<DraftComplaint>> loadDrafts() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_draftsKey);
    if (raw == null || raw.isEmpty) return const [];
    try {
      final list = jsonDecode(raw) as List<dynamic>;
      return list
          .map((e) => DraftComplaint.fromJson(e as Map<String, dynamic>))
          .toList()
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveDrafts(List<DraftComplaint> drafts) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _draftsKey,
      jsonEncode(drafts.map((d) => d.toJson()).toList()),
    );
  }

  Future<String?> loadLastSync() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_lastSyncKey);
  }

  Future<String> saveSyncTimestampNow() async {
    final now = DateTime.now().toIso8601String();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastSyncKey, now);
    return now;
  }
}
