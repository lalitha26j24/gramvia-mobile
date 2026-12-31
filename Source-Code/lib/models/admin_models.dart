enum AdminContentType {
  guide('Guide'),
  scheme('Scheme'),
  announcement('Announcement'),
  translation('Translation');

  const AdminContentType(this.label);

  final String label;
}

enum AdminVerificationState {
  pending('Pending Review'),
  verified('Verified'),
  flagged('Needs Revision');

  const AdminVerificationState(this.label);

  final String label;
}

class AdminContentItem {
  const AdminContentItem({
    required this.id,
    required this.title,
    required this.type,
    required this.language,
    required this.verification,
    required this.updatedBy,
    required this.updatedAtLabel,
  });

  final String id;
  final String title;
  final AdminContentType type;
  final String language;
  final AdminVerificationState verification;
  final String updatedBy;
  final String updatedAtLabel;

  AdminContentItem copyWith({
    AdminVerificationState? verification,
    String? updatedAtLabel,
  }) {
    return AdminContentItem(
      id: id,
      title: title,
      type: type,
      language: language,
      verification: verification ?? this.verification,
      updatedBy: updatedBy,
      updatedAtLabel: updatedAtLabel ?? this.updatedAtLabel,
    );
  }
}

class AdminFeedbackItem {
  const AdminFeedbackItem({
    required this.id,
    required this.userLabel,
    required this.rating,
    required this.message,
    required this.module,
    required this.isReviewed,
  });

  final String id;
  final String userLabel;
  final int rating;
  final String message;
  final String module;
  final bool isReviewed;

  AdminFeedbackItem copyWith({bool? isReviewed}) {
    return AdminFeedbackItem(
      id: id,
      userLabel: userLabel,
      rating: rating,
      message: message,
      module: module,
      isReviewed: isReviewed ?? this.isReviewed,
    );
  }
}

class AdminAnalyticsSnapshot {
  const AdminAnalyticsSnapshot({
    required this.activeCitizens,
    required this.verifiedItems,
    required this.pendingReviews,
    required this.resolvedComplaints,
    required this.avgFeedbackRating,
  });

  final int activeCitizens;
  final int verifiedItems;
  final int pendingReviews;
  final int resolvedComplaints;
  final double avgFeedbackRating;
}
