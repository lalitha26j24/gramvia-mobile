import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/tracked_application.dart';

class TrackingNotificationItem {
  const TrackingNotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
    required this.source,
    required this.isUrgent,
  });

  final String id;
  final String title;
  final String body;
  final DateTime timestamp;
  final VerificationSource source;
  final bool isUrgent;
}

class TrackingService {
  TrackingService._();

  static final TrackingService instance = TrackingService._();

  static const _storageKey = 'gramvia_application_tracking_v1';

  Future<List<TrackedApplication>> loadItems() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }
    try {
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .map((item) => TrackedApplication.fromJson(item as Map<String, dynamic>))
          .toList()
        ..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveItems(List<TrackedApplication> items) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(items.map((i) => i.toJson()).toList());
    await prefs.setString(_storageKey, encoded);
  }

  List<TrackingNotificationItem> buildNotifications(
    List<TrackedApplication> items,
  ) {
    final notifications = <TrackingNotificationItem>[];
    for (final item in items) {
      final state = item.timeliness;
      if (state == TimelinessState.overdue) {
        notifications.add(
          TrackingNotificationItem(
            id: 'overdue_${item.id}',
            title: 'Follow-up overdue: ${item.title}',
            body:
                '${item.referenceId} (${item.source.label}) passed its follow-up date.',
            timestamp: item.followUpDate ?? item.updatedAt,
            source: item.source,
            isUrgent: true,
          ),
        );
      } else if (state == TimelinessState.dueSoon && item.reminderEnabled) {
        notifications.add(
          TrackingNotificationItem(
            id: 'due_${item.id}',
            title: 'Upcoming reminder: ${item.title}',
            body: item.reminderNote?.isNotEmpty == true
                ? item.reminderNote!
                : 'Follow-up due soon for ${item.referenceId}.',
            timestamp: item.followUpDate ?? item.updatedAt,
            source: item.source,
            isUrgent: false,
          ),
        );
      }
    }
    notifications.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return notifications;
  }
}
