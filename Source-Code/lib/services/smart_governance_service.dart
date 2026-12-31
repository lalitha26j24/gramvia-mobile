class ServiceJourneyStep {
  const ServiceJourneyStep({
    required this.problem,
    required this.serviceName,
    required this.recommendedOffice,
    required this.estimatedDays,
    required this.requiredDocs,
    required this.sourceLabel,
    required this.lastVerified,
  });

  final String problem;
  final String serviceName;
  final String recommendedOffice;
  final String estimatedDays;
  final List<String> requiredDocs;
  final String sourceLabel;
  final DateTime lastVerified;

  bool get isFresh => DateTime.now().difference(lastVerified).inDays <= 90;
}

class SmartGovernanceService {
  SmartGovernanceService._();

  static final SmartGovernanceService instance = SmartGovernanceService._();

  static final List<ServiceJourneyStep> journeys = [
    ServiceJourneyStep(
      problem: 'Need income proof for scholarship or subsidy',
      serviceName: 'Income Certificate',
      recommendedOffice: 'e-Sevai Centre — Town Hall',
      estimatedDays: '7–15 working days',
      requiredDocs: ['Aadhaar Card', 'Ration Card', 'Salary / Income Proof', 'Photo'],
      sourceLabel: 'Tamil Nadu e-Sevai Portal (Sample)',
      lastVerified: DateTime(2026, 12, 1),
    ),
    ServiceJourneyStep(
      problem: 'Streetlight or water pipe broken in my ward',
      serviceName: 'Village Civic Grievance',
      recommendedOffice: 'Gram Panchayat Office — Ward 1',
      estimatedDays: '3–7 working days',
      requiredDocs: ['Photo of issue', 'Ward / Landmark', 'Location GPS'],
      sourceLabel: 'Gram Panchayat Notice Board (Sample)',
      lastVerified: DateTime(2026, 12, 15),
    ),
    ServiceJourneyStep(
      problem: 'Planning rainwater harvesting installation',
      serviceName: 'Rainwater Subsidy & Audit',
      recommendedOffice: 'Block Development Office (BDO)',
      estimatedDays: '15–30 working days',
      requiredDocs: ['Land / House Tax Receipt', 'Roof Estimate', 'ID Proof'],
      sourceLabel: 'GPDP Public Portal (Sample)',
      lastVerified: DateTime(2026, 8, 10),
    ),
  ];

  /// Computes Application Readiness Score (0–100%).
  int computeReadinessScore({
    required int completedItems,
    required int totalItems,
  }) {
    if (totalItems <= 0) return 0;
    return ((completedItems / totalItems) * 100).round().clamp(0, 100);
  }

  /// Detects potential duplicate complaints using token overlap.
  List<String> findSimilarComplaints({
    required String newTitle,
    required List<String> existingTitles,
    double threshold = 0.4,
  }) {
    final newTokens = _tokenize(newTitle);
    if (newTokens.isEmpty) return const [];
    final matches = <String>[];
    for (final title in existingTitles) {
      final tokens = _tokenize(title);
      if (tokens.isEmpty) continue;
      final overlap = newTokens.intersection(tokens).length;
      final score = overlap / newTokens.union(tokens).length;
      if (score >= threshold) {
        matches.add(title);
      }
    }
    return matches;
  }

  Set<String> _tokenize(String text) {
    return text
        .toLowerCase()
        .replaceAll(RegExp(r'[^a-z0-9\s]'), ' ')
        .split(RegExp(r'\s+'))
        .where((w) => w.length > 2)
        .toSet();
  }
}
