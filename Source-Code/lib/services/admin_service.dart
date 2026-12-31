import '../models/admin_models.dart';

class AdminService {
  AdminService._();

  static final AdminService instance = AdminService._();

  /// Demo admin PIN for local prototype verification.
  static const String demoPin = '2026';

  bool verifyPin(String input) => input.trim() == demoPin;

  List<AdminContentItem> initialContentItems() => const [
        AdminContentItem(
          id: 'adm-1',
          title: 'Income Certificate e-Sevai Guide',
          type: AdminContentType.guide,
          language: 'English / Tamil',
          verification: AdminVerificationState.verified,
          updatedBy: 'Editor A',
          updatedAtLabel: 'Dec 2026',
        ),
        AdminContentItem(
          id: 'adm-2',
          title: 'Rainwater Tank Subsidy Eligibility',
          type: AdminContentType.scheme,
          language: 'English',
          verification: AdminVerificationState.pending,
          updatedBy: 'Editor B',
          updatedAtLabel: 'Today',
        ),
        AdminContentItem(
          id: 'adm-3',
          title: 'Gram Sabha Notice — 26 Jan 2027',
          type: AdminContentType.announcement,
          language: 'Tamil',
          verification: AdminVerificationState.verified,
          updatedBy: 'Panchayat Clerk',
          updatedAtLabel: 'Today',
        ),
        AdminContentItem(
          id: 'adm-4',
          title: 'CPGRAMS Tutorial Translation (Hindi)',
          type: AdminContentType.translation,
          language: 'Hindi',
          verification: AdminVerificationState.flagged,
          updatedBy: 'Translator C',
          updatedAtLabel: 'Yesterday',
        ),
      ];

  List<AdminFeedbackItem> initialFeedback() => const [
        AdminFeedbackItem(
          id: 'fb-1',
          userLabel: 'Ward 2 Resident',
          rating: 5,
          message: 'Document scanner makes storing certificates very easy.',
          module: 'Scanner',
          isReviewed: false,
        ),
        AdminFeedbackItem(
          id: 'fb-2',
          userLabel: 'Ward 4 Resident',
          rating: 4,
          message: 'Please add more offline checklists for ration card updates.',
          module: 'Offline Mode',
          isReviewed: true,
        ),
        AdminFeedbackItem(
          id: 'fb-3',
          userLabel: 'Ward 1 Resident',
          rating: 5,
          message: 'High contrast mode is helpful in bright sunlight.',
          module: 'Accessibility',
          isReviewed: false,
        ),
      ];

  AdminAnalyticsSnapshot computeAnalytics({
    required List<AdminContentItem> content,
    required List<AdminFeedbackItem> feedback,
    required int resolvedComplaints,
  }) {
    final verified = content
        .where((c) => c.verification == AdminVerificationState.verified)
        .length;
    final pending = content
        .where((c) => c.verification == AdminVerificationState.pending)
        .length;
    final avgRating = feedback.isEmpty
        ? 0.0
        : feedback.map((f) => f.rating).reduce((a, b) => a + b) /
            feedback.length;
    return AdminAnalyticsSnapshot(
      activeCitizens: 1248,
      verifiedItems: verified,
      pendingReviews: pending,
      resolvedComplaints: resolvedComplaints,
      avgFeedbackRating: avgRating,
    );
  }
}
