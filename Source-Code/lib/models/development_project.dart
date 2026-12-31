enum DevelopmentItemType {
  project('Project'),
  plan('Development Plan'),
  asset('Public Asset');

  const DevelopmentItemType(this.label);

  final String label;
}

class DevelopmentItem {
  const DevelopmentItem({
    required this.id,
    required this.title,
    required this.type,
    required this.sector,
    required this.ward,
    required this.status,
    required this.progress,
    required this.budgetLabel,
    required this.sourceLabel,
    required this.summary,
    required this.lastUpdated,
  });

  final String id;
  final String title;
  final DevelopmentItemType type;
  final String sector;
  final String ward;
  final String status;
  final double progress; // 0.0 to 1.0
  final String budgetLabel;
  final String sourceLabel;
  final String summary;
  final String lastUpdated;
}

class GramSabhaMeeting {
  const GramSabhaMeeting({
    required this.title,
    required this.dateLabel,
    required this.venue,
    required this.agenda,
    required this.sourceLabel,
  });

  final String title;
  final String dateLabel;
  final String venue;
  final List<String> agenda;
  final String sourceLabel;
}

class CitizenSuggestion {
  const CitizenSuggestion({
    required this.id,
    required this.kind, // 'Question' or 'Suggestion'
    required this.topic,
    required this.text,
    required this.createdAt,
  });

  final String id;
  final String kind;
  final String topic;
  final String text;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'kind': kind,
        'topic': topic,
        'text': text,
        'createdAt': createdAt.toIso8601String(),
      };

  factory CitizenSuggestion.fromJson(Map<String, dynamic> json) {
    return CitizenSuggestion(
      id: json['id'] as String? ?? '',
      kind: json['kind'] as String? ?? 'Suggestion',
      topic: json['topic'] as String? ?? 'General',
      text: json['text'] as String? ?? '',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}
