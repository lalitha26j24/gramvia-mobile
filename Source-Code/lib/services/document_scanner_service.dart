import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/scanned_document.dart';

class ClassificationResult {
  const ClassificationResult({
    required this.category,
    required this.confidence,
    required this.suggestedFolder,
    required this.suggestedTags,
  });

  final DocumentCategory category;
  final double confidence;
  final String suggestedFolder;
  final List<String> suggestedTags;
}

class DocumentScannerService {
  DocumentScannerService._();

  static final DocumentScannerService instance = DocumentScannerService._();

  static const _storageKey = 'gramvia_secure_documents_v1';
  static const _vaultSalt = 'gramvia_vault_2026';

  static const List<String> defaultFolders = [
    'General',
    'Identity',
    'Finance',
    'Certificates',
    'Notices',
  ];

  /// Lightweight deterministic obfuscation for local vault storage.
  /// Replace with platform keystore / AES-GCM when native plugins are added.
  String _encodeSecure(String plainText) {
    final saltBytes = utf8.encode(_vaultSalt);
    final dataBytes = utf8.encode(plainText);
    final out = List<int>.generate(
      dataBytes.length,
      (i) => dataBytes[i] ^ saltBytes[i % saltBytes.length],
    );
    return base64Encode(out);
  }

  String _decodeSecure(String encoded) {
    final saltBytes = utf8.encode(_vaultSalt);
    final dataBytes = base64Decode(encoded);
    final out = List<int>.generate(
      dataBytes.length,
      (i) => dataBytes[i] ^ saltBytes[i % saltBytes.length],
    );
    return utf8.decode(out);
  }

  ClassificationResult classifyDocument(String text, {String title = ''}) {
    final sample = '$title $text'.toLowerCase();

    if (_containsAny(sample, ['aadhaar', 'passport', 'id card', 'license', 'voter', 'pan card'])) {
      return const ClassificationResult(
        category: DocumentCategory.idCard,
        confidence: 0.94,
        suggestedFolder: 'Identity',
        suggestedTags: ['identity', 'verified'],
      );
    }
    if (_containsAny(sample, ['invoice', 'subtotal', 'due date', 'bill to', 'gstin'])) {
      return const ClassificationResult(
        category: DocumentCategory.invoice,
        confidence: 0.91,
        suggestedFolder: 'Finance',
        suggestedTags: ['invoice', 'payment'],
      );
    }
    if (_containsAny(sample, ['receipt', 'total paid', 'thank you for your purchase', 'cash', 'tax'])) {
      return const ClassificationResult(
        category: DocumentCategory.receipt,
        confidence: 0.89,
        suggestedFolder: 'Finance',
        suggestedTags: ['receipt', 'expense'],
      );
    }
    if (_containsAny(sample, ['certificate', 'certify', 'awarded', 'completion', 'land record', 'deed'])) {
      return const ClassificationResult(
        category: DocumentCategory.certificate,
        confidence: 0.92,
        suggestedFolder: 'Certificates',
        suggestedTags: ['certificate', 'official'],
      );
    }
    if (_containsAny(sample, ['dear', 'notice', 'subject:', 'regards', 'municipal', 'gram panchayat'])) {
      return const ClassificationResult(
        category: DocumentCategory.letter,
        confidence: 0.84,
        suggestedFolder: 'Notices',
        suggestedTags: ['notice', 'correspondence'],
      );
    }

    return const ClassificationResult(
      category: DocumentCategory.other,
      confidence: 0.62,
      suggestedFolder: 'General',
      suggestedTags: ['scanned'],
    );
  }

  bool _containsAny(String source, List<String> keywords) {
    for (final keyword in keywords) {
      if (source.contains(keyword)) return true;
    }
    return false;
  }

  /// Simulates OCR extraction for a newly captured camera scan.
  String extractOcrFromPreset(String presetKey) {
    switch (presetKey) {
      case 'receipt':
        return 'Gramvia Hardware Store\nReceipt #48291\nItem: Rainwater Filter Kit\nSubtotal: ₹1,450.00\nTax (18%): ₹261.00\nTotal Paid: ₹1,711.00\nThank you for your purchase.';
      case 'certificate':
        return 'Certificate of Completion\nThis is to certify that the rainwater harvesting tank installation at Ward 4 has been inspected and approved.\nIssued by: Gram Panchayat Water Board.';
      case 'invoice':
        return 'INVOICE #INV-2026-118\nBill To: Gramvia Household\nService: Roof Catchment Audit\nDue Date: 15 Jan 2027\nGSTIN: 29ABCDE1234F1Z5\nSubtotal: ₹3,200.00';
      case 'id':
        return 'Government ID Card\nName: Demo Resident\nID Number: XXXX-XXXX-4920\nIssued for verified local access.';
      default:
        return 'Official Notice\nSubject: Water Conservation Drive\nDear Resident,\nPlease submit your roof area estimate before the end of the month.\nRegards,\nGram Panchayat Office.';
    }
  }

  Future<List<ScannedDocument>> loadDocuments() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return const [];
    }
    try {
      final decoded = _decodeSecure(raw);
      final list = jsonDecode(decoded) as List<dynamic>;
      return list
          .map((item) => ScannedDocument.fromJson(item as Map<String, dynamic>))
          .toList()
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    } catch (_) {
      return const [];
    }
  }

  Future<void> saveDocuments(List<ScannedDocument> documents) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonString = jsonEncode(documents.map((d) => d.toJson()).toList());
    await prefs.setString(_storageKey, _encodeSecure(jsonString));
  }
}
