enum VerificationSource {
  verifiedOfficial('Verified Official', 'Confirmed via official panchayat/portal sync'),
  localRecord('Local Record', 'Saved on this device only — not officially verified');

  const VerificationSource(this.label, this.description);

  final String label;
  final String description;

  static VerificationSource fromName(String? value) {
    return VerificationSource.values.firstWhere(
      (s) => s.name == value,
      orElse: () => VerificationSource.localRecord,
    );
  }
}

enum TimelinessState {
  onTrack('On Track'),
  dueSoon('Due Soon'),
  overdue('Overdue'),
  completed('Completed');

  const TimelinessState(this.label);

  final String label;
}

class StatusTimelineEntry {
  const StatusTimelineEntry({
    required this.status,
    required this.timestamp,
    required this.source,
    this.note,
  });

  final String status;
  final DateTime timestamp;
  final VerificationSource source;
  final String? note;

  Map<String, dynamic> toJson() => {
        'status': status,
        'timestamp': timestamp.toIso8601String(),
        'source': source.name,
        'note': note,
      };

  factory StatusTimelineEntry.fromJson(Map<String, dynamic> json) {
    return StatusTimelineEntry(
      status: json['status'] as String? ?? 'Updated',
      timestamp: DateTime.tryParse(json['timestamp'] as String? ?? '') ??
          DateTime.now(),
      source: VerificationSource.fromName(json['source'] as String?),
      note: json['note'] as String?,
    );
  }
}

class TrackedApplication {
  const TrackedApplication({
    required this.id,
    required this.referenceId,
    required this.title,
    required this.type,
    required this.currentStatus,
    required this.source,
    required this.updatedAt,
    required this.timeline,
    this.followUpDate,
    this.reminderEnabled = false,
    this.reminderNote,
    this.isCompleted = false,
  });

  final String id;
  final String referenceId;
  final String title;
  final String type; // e.g. 'Complaint', 'Scheme Application', 'Certificate'
  final String currentStatus;
  final VerificationSource source;
  final DateTime updatedAt;
  final DateTime? followUpDate;
  final bool reminderEnabled;
  final String? reminderNote;
  final bool isCompleted;
  final List<StatusTimelineEntry> timeline;

  TimelinessState get timeliness {
    if (isCompleted || currentStatus.toLowerCase() == 'resolved') {
      return TimelinessState.completed;
    }
    if (followUpDate == null) return TimelinessState.onTrack;
    final now = DateTime.now();
    final diff = followUpDate!.difference(now);
    if (diff.isNegative) return TimelinessState.overdue;
    if (diff.inHours <= 48) return TimelinessState.dueSoon;
    return TimelinessState.onTrack;
  }

  TrackedApplication copyWith({
    String? title,
    String? currentStatus,
    VerificationSource? source,
    DateTime? updatedAt,
    DateTime? followUpDate,
    bool? reminderEnabled,
    String? reminderNote,
    bool? isCompleted,
    List<StatusTimelineEntry>? timeline,
  }) {
    return TrackedApplication(
      id: id,
      referenceId: referenceId,
      title: title ?? this.title,
      type: type,
      currentStatus: currentStatus ?? this.currentStatus,
      source: source ?? this.source,
      updatedAt: updatedAt ?? this.updatedAt,
      followUpDate: followUpDate ?? this.followUpDate,
      reminderEnabled: reminderEnabled ?? this.reminderEnabled,
      reminderNote: reminderNote ?? this.reminderNote,
      isCompleted: isCompleted ?? this.isCompleted,
      timeline: timeline ?? this.timeline,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'referenceId': referenceId,
        'title': title,
        'type': type,
        'currentStatus': currentStatus,
        'source': source.name,
        'updatedAt': updatedAt.toIso8601String(),
        'followUpDate': followUpDate?.toIso8601String(),
        'reminderEnabled': reminderEnabled,
        'reminderNote': reminderNote,
        'isCompleted': isCompleted,
        'timeline': timeline.map((e) => e.toJson()).toList(),
      };

  factory TrackedApplication.fromJson(Map<String, dynamic> json) {
    return TrackedApplication(
      id: json['id'] as String? ?? '',
      referenceId: json['referenceId'] as String? ?? 'LOCAL-0000',
      title: json['title'] as String? ?? 'Untitled Activity',
      type: json['type'] as String? ?? 'Application',
      currentStatus: json['currentStatus'] as String? ?? 'Recorded',
      source: VerificationSource.fromName(json['source'] as String?),
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
          DateTime.now(),
      followUpDate: json['followUpDate'] != null
          ? DateTime.tryParse(json['followUpDate'] as String)
          : null,
      reminderEnabled: json['reminderEnabled'] as bool? ?? false,
      reminderNote: json['reminderNote'] as String?,
      isCompleted: json['isCompleted'] as bool? ?? false,
      timeline: (json['timeline'] as List<dynamic>?)
              ?.map((e) => StatusTimelineEntry.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );
  }
}
