enum AcademyCategory {
  rights('Citizen Rights'),
  panchayat('Panchayat'),
  safety('Digital Safety'),
  portals('Gov Portals');

  const AcademyCategory(this.label);

  final String label;
}

class QuizQuestion {
  const QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}

class AcademyModule {
  const AcademyModule({
    required this.id,
    required this.title,
    required this.category,
    required this.durationMinutes,
    required this.summary,
    required this.keyPoints,
    this.portalName,
    this.quiz,
  });

  final String id;
  final String title;
  final AcademyCategory category;
  final int durationMinutes;
  final String summary;
  final List<String> keyPoints;
  final String? portalName;
  final List<QuizQuestion>? quiz;
}
