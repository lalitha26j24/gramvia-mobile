import 'dart:convert';

enum DocumentCategory {
  idCard('ID Card', 'Identity & government documents'),
  receipt('Receipt', 'Bills, purchases & tax receipts'),
  certificate('Certificate', 'Land, water & academic certificates'),
  invoice('Invoice', 'Service invoices & estimates'),
  letter('Letter', 'Official letters & notices'),
  other('Other', 'General scanned documents');

  const DocumentCategory(this.label, this.description);

  final String label;
  final String description;

  static DocumentCategory fromName(String? value) {
    return DocumentCategory.values.firstWhere(
      (c) => c.name == value,
      orElse: () => DocumentCategory.other,
    );
  }
}

class ScannedDocument {
  const ScannedDocument({
    required this.id,
    required this.title,
    required this.category,
    required this.confidence,
    required this.ocrText,
    required this.folder,
    required this.createdAt,
    required this.isEncrypted,
    this.isFavorite = false,
    this.tags = const [],
  });

  final String id;
  final String title;
  final DocumentCategory category;
  final double confidence;
  final String ocrText;
  final String folder;
  final DateTime createdAt;
  final bool isEncrypted;
  final bool isFavorite;
  final List<String> tags;

  ScannedDocument copyWith({
    String? title,
    DocumentCategory? category,
    double? confidence,
    String? ocrText,
    String? folder,
    bool? isEncrypted,
    bool? isFavorite,
    List<String>? tags,
  }) {
    return ScannedDocument(
      id: id,
      title: title ?? this.title,
      category: category ?? this.category,
      confidence: confidence ?? this.confidence,
      ocrText: ocrText ?? this.ocrText,
      folder: folder ?? this.folder,
      createdAt: createdAt,
      isEncrypted: isEncrypted ?? this.isEncrypted,
      isFavorite: isFavorite ?? this.isFavorite,
      tags: tags ?? this.tags,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category.name,
        'confidence': confidence,
        'ocrText': ocrText,
        'folder': folder,
        'createdAt': createdAt.toIso8601String(),
        'isEncrypted': isEncrypted,
        'isFavorite': isFavorite,
        'tags': tags,
      };

  factory ScannedDocument.fromJson(Map<String, dynamic> json) {
    return ScannedDocument(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? 'Untitled Document',
      category: DocumentCategory.fromName(json['category'] as String?),
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0.0,
      ocrText: json['ocrText'] as String? ?? '',
      folder: json['folder'] as String? ?? 'General',
      createdAt: DateTime.tryParse(json['createdAt'] as String? ?? '') ??
          DateTime.now(),
      isEncrypted: json['isEncrypted'] as bool? ?? true,
      isFavorite: json['isFavorite'] as bool? ?? false,
      tags: (json['tags'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          const [],
    );
  }

  String toEncodedJson() => jsonEncode(toJson());
}
