class FamilyMemberProfile {
  const FamilyMemberProfile({
    required this.id,
    required this.name,
    required this.relation,
    required this.preferredLanguage,
  });

  final String id;
  final String name;
  final String relation;
  final String preferredLanguage;

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'relation': relation,
        'preferredLanguage': preferredLanguage,
      };

  factory FamilyMemberProfile.fromJson(Map<String, dynamic> json) {
    return FamilyMemberProfile(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? 'Member',
      relation: json['relation'] as String? ?? 'Self',
      preferredLanguage: json['preferredLanguage'] as String? ?? 'English',
    );
  }
}

enum OfflineItemKind {
  guide('Offline Guide'),
  scheme('Saved Scheme'),
  checklist('Checklist');

  const OfflineItemKind(this.label);

  final String label;

  static OfflineItemKind fromName(String? value) {
    return OfflineItemKind.values.firstWhere(
      (k) => k.name == value,
      orElse: () => OfflineItemKind.guide,
    );
  }
}

class OfflineSavedItem {
  const OfflineSavedItem({
    required this.id,
    required this.profileId,
    required this.title,
    required this.kind,
    required this.summary,
    this.isCompleted = false,
  });

  final String id;
  final String profileId;
  final String title;
  final OfflineItemKind kind;
  final String summary;
  final bool isCompleted;

  OfflineSavedItem copyWith({bool? isCompleted}) {
    return OfflineSavedItem(
      id: id,
      profileId: profileId,
      title: title,
      kind: kind,
      summary: summary,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'profileId': profileId,
        'title': title,
        'kind': kind.name,
        'summary': summary,
        'isCompleted': isCompleted,
      };

  factory OfflineSavedItem.fromJson(Map<String, dynamic> json) {
    return OfflineSavedItem(
      id: json['id'] as String? ?? '',
      profileId: json['profileId'] as String? ?? 'default',
      title: json['title'] as String? ?? 'Untitled',
      kind: OfflineItemKind.fromName(json['kind'] as String?),
      summary: json['summary'] as String? ?? '',
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }
}

class DraftComplaint {
  const DraftComplaint({
    required this.id,
    required this.profileId,
    required this.title,
    required this.category,
    required this.notes,
    required this.updatedAt,
    this.isSynced = false,
  });

  final String id;
  final String profileId;
  final String title;
  final String category;
  final String notes;
  final DateTime updatedAt;
  final bool isSynced;

  DraftComplaint copyWith({bool? isSynced}) {
    return DraftComplaint(
      id: id,
      profileId: profileId,
      title: title,
      category: category,
      notes: notes,
      updatedAt: updatedAt,
      isSynced: isSynced ?? this.isSynced,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'profileId': profileId,
        'title': title,
        'category': category,
        'notes': notes,
        'updatedAt': updatedAt.toIso8601String(),
        'isSynced': isSynced,
      };

  factory DraftComplaint.fromJson(Map<String, dynamic> json) {
    return DraftComplaint(
      id: json['id'] as String? ?? '',
      profileId: json['profileId'] as String? ?? 'default',
      title: json['title'] as String? ?? 'Draft Complaint',
      category: json['category'] as String? ?? 'Water',
      notes: json['notes'] as String? ?? '',
      updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? '') ??
          DateTime.now(),
      isSynced: json['isSynced'] as bool? ?? false,
    );
  }
}
