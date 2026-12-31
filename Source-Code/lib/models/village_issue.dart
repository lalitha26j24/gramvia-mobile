enum IssueCategory {
  roads('Roads', 'Potholes, broken pavement & road damage'),
  water('Water', 'Pipe leaks, supply disruption & quality'),
  drainage('Drainage', 'Blocked drains, overflow & flooding'),
  streetlights('Streetlights', 'Non-working lights & dark stretches'),
  garbage('Garbage', 'Missed pickup, dumping & waste bins'),
  infrastructure('Infrastructure', 'Bridges, public buildings & railings');

  const IssueCategory(this.label, this.description);

  final String label;
  final String description;

  static IssueCategory fromName(String? value) {
    return IssueCategory.values.firstWhere(
      (c) => c.name == value,
      orElse: () => IssueCategory.infrastructure,
    );
  }
}

enum IssueStatus {
  submitted('Submitted'),
  inReview('In Review'),
  assigned('Assigned'),
  resolved('Resolved');

  const IssueStatus(this.label);

  final String label;

  static IssueStatus fromName(String? value) {
    return IssueStatus.values.firstWhere(
      (s) => s.name == value,
      orElse: () => IssueStatus.submitted,
    );
  }
}

class VillageIssue {
  const VillageIssue({
    required this.id,
    required this.referenceId,
    required this.title,
    required this.description,
    required this.category,
    required this.status,
    required this.location,
    required this.createdAt,
    this.coordinates,
    this.photoLabel,
    this.ward = 'Ward 1',
  });

  final String id;
  final String referenceId;
  final String title;
  final String description;
  final IssueCategory category;
  final IssueStatus status;
  final String location;
  final String? coordinates;
  final String? photoLabel;
  final String ward;
  final DateTime createdAt;

  VillageIssue copyWith({
    String? title,
    String? description,
    IssueCategory? category,
    IssueStatus? status,
    String? location,
    String? coordinates,
    String? photoLabel,
    String? ward,
  }) {
    return VillageIssue(
      id: id,
      referenceId: referenceId,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      status: status ?? this.status,
      location: location ?? this.location,
      coordinates: coordinates ?? this.coordinates,
      photoLabel: photoLabel ?? this.photoLabel,
      ward: ward ?? this.ward,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'referenceId': referenceId,
        'title': title,
        'description': description,
        'category': category.name,
        'status': status.name,
        'location': location,
        'coordinates': coordinates,
        'photoLabel': photoLabel,
        'ward': ward,
        'createdAt': createdAt.toIso8601String(),
      };

  factory VillageIssue.fromJson(Map<String, dynamic> json) {
    return VillageIssue(
      id: json['id'] as String? ?? '',
      referenceId: json['referenceId'] as String? ?? 'GRM-00000000-0000',
      title: json['title'] as String? ?? 'Untitled Issue',
      description: json['description'] as String? ?? '',
      category: IssueCategory.fromName(json['category'] as String?),
      status: IssueStatus.fromName(json['status'] as String?),
      location: json['location'] as String? ?? '',
      coordinates: json['coordinates'] as String?,
      photoLabel: json['photoLabel'] as String?,
      ward: json['ward'] as String? ?? 'Ward 1',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
