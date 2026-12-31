import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/models/admin_models.dart';
import 'package:rainwater_calculator/models/government_office.dart';
import 'package:rainwater_calculator/models/scanned_document.dart';
import 'package:rainwater_calculator/models/tracked_application.dart';
import 'package:rainwater_calculator/services/admin_service.dart';
import 'package:rainwater_calculator/services/document_scanner_service.dart';
import 'package:rainwater_calculator/services/issue_reporting_service.dart';
import 'package:rainwater_calculator/services/office_finder_service.dart';
import 'package:rainwater_calculator/services/tracking_service.dart';

void main() {
  group('DocumentScannerService (OCR & AI Classification)', () {
    final service = DocumentScannerService.instance;

    test('classifies receipt OCR text accurately', () {
      final result = service.classifyDocument(
        service.extractOcrFromPreset('receipt'),
      );
      expect(result.category, DocumentCategory.receipt);
      expect(result.suggestedFolder, 'Finance');
      expect(result.confidence, greaterThan(0.8));
    });

    test('classifies unknown text as other gracefully', () {
      final result = service.classifyDocument('random note without keywords');
      expect(result.category, DocumentCategory.other);
      expect(result.suggestedFolder, 'General');
    });
  });

  group('IssueReportingService', () {
    final service = IssueReportingService.instance;

    test('generates GRM-YYYYMMDD-XXXX reference IDs', () {
      final id = service.generateReferenceId(DateTime(2026, 12, 31));
      expect(id, startsWith('GRM-20261231-'));
      expect(id.length, 17);
    });

    test('simulates GPS coordinates for wards', () {
      final coords = service.simulateGpsCoordinates('Ward 2');
      expect(coords, contains(','));
    });
  });

  group('TrackingService (Timeliness & Notifications)', () {
    final service = TrackingService.instance;

    test('marks past follow-up date as overdue and emits urgent alert', () {
      final overdue = TrackedApplication(
        id: 't1',
        referenceId: 'GRM-20261201-1234',
        title: 'Water Leak',
        type: 'Complaint',
        currentStatus: 'Submitted',
        source: VerificationSource.localRecord,
        updatedAt: DateTime.now(),
        followUpDate: DateTime.now().subtract(const Duration(days: 2)),
        reminderEnabled: true,
        timeline: const [],
      );
      expect(overdue.timeliness, TimelinessState.overdue);
      final alerts = service.buildNotifications([overdue]);
      expect(alerts.length, 1);
      expect(alerts.first.isUrgent, isTrue);
    });
  });

  group('OfficeFinderService', () {
    final service = OfficeFinderService.instance;

    test('filters offices by type and sorts by distance', () {
      final results = service.search(type: OfficeType.eSevai);
      expect(results, isNotEmpty);
      expect(results.every((o) => o.type == OfficeType.eSevai), isTrue);
      for (var i = 1; i < results.length; i++) {
        expect(results[i].distanceKm, greaterThanOrEqualTo(results[i - 1].distanceKm));
      }
    });
  });

  group('AdminService (Security & Analytics)', () {
    final service = AdminService.instance;

    test('verifies demo PIN and rejects invalid PIN', () {
      expect(service.verifyPin(AdminService.demoPin), isTrue);
      expect(service.verifyPin('0000'), isFalse);
    });

    test('computes analytics snapshot accurately', () {
      final content = service.initialContentItems();
      final feedback = service.initialFeedback();
      final stats = service.computeAnalytics(
        content: content,
        feedback: feedback,
        resolvedComplaints: 10,
      );
      expect(stats.resolvedComplaints, 10);
      expect(stats.verifiedItems,
          content.where((c) => c.verification == AdminVerificationState.verified).length);
      expect(stats.avgFeedbackRating, greaterThan(0));
    });
  });
}
