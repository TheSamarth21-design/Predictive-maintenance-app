library;

/// Data models for the AI Knowledge Base feature.

// ── Document Model ───────────────────────────────────────────────────────────

class KBDocument {
  final String id;
  final String filename;
  final String fileType;
  final int fileSize;
  final String? mimeType;
  final String documentCategory;
  final String? extractedText;
  final String? aiSummary;
  final Map<String, dynamic>? aiMetadata;
  final String processingStatus;
  final String? errorMessage;
  final String uploadedBy;
  final String createdAt;
  final String updatedAt;

  KBDocument({
    required this.id,
    required this.filename,
    required this.fileType,
    required this.fileSize,
    this.mimeType,
    required this.documentCategory,
    this.extractedText,
    this.aiSummary,
    this.aiMetadata,
    required this.processingStatus,
    this.errorMessage,
    required this.uploadedBy,
    required this.createdAt,
    required this.updatedAt,
  });

  factory KBDocument.fromJson(Map<String, dynamic> json) => KBDocument(
        id: json['id'] as String,
        filename: json['filename'] as String,
        fileType: json['file_type'] as String,
        fileSize: json['file_size'] as int,
        mimeType: json['mime_type'] as String?,
        documentCategory: json['document_category'] as String,
        extractedText: json['extracted_text'] as String?,
        aiSummary: json['ai_summary'] as String?,
        aiMetadata: json['ai_metadata'] as Map<String, dynamic>?,
        processingStatus: json['processing_status'] as String,
        errorMessage: json['error_message'] as String?,
        uploadedBy: json['uploaded_by'] as String,
        createdAt: json['created_at'] as String,
        updatedAt: json['updated_at'] as String,
      );

  /// Human-readable file size string.
  String get fileSizeFormatted {
    if (fileSize < 1024) return '$fileSize B';
    if (fileSize < 1024 * 1024) return '${(fileSize / 1024).toStringAsFixed(1)} KB';
    return '${(fileSize / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  bool get isCompleted => processingStatus == 'completed';
  bool get isProcessing => processingStatus == 'processing';
  bool get isFailed => processingStatus == 'failed';
}

// ── Document List Response ───────────────────────────────────────────────────

class KBDocumentListResponse {
  final int count;
  final List<KBDocument> documents;

  KBDocumentListResponse({required this.count, required this.documents});

  factory KBDocumentListResponse.fromJson(Map<String, dynamic> json) =>
      KBDocumentListResponse(
        count: json['count'] as int,
        documents: (json['documents'] as List)
            .map((d) => KBDocument.fromJson(d as Map<String, dynamic>))
            .toList(),
      );
}

// ── Stats ────────────────────────────────────────────────────────────────────

class KBStats {
  final int totalDocuments;
  final int completed;
  final int processing;
  final int failed;
  final Map<String, int> categories;

  KBStats({
    required this.totalDocuments,
    required this.completed,
    required this.processing,
    required this.failed,
    required this.categories,
  });

  factory KBStats.fromJson(Map<String, dynamic> json) => KBStats(
        totalDocuments: json['total_documents'] as int? ?? 0,
        completed: json['completed'] as int? ?? 0,
        processing: json['processing'] as int? ?? 0,
        failed: json['failed'] as int? ?? 0,
        categories: (json['categories'] as Map<String, dynamic>?)
                ?.map((k, v) => MapEntry(k, v as int)) ??
            {},
      );
}

// ── Search Models ────────────────────────────────────────────────────────────

class SearchResultItem {
  final String documentId;
  final String filename;
  final String documentCategory;
  final double relevanceScore;
  final String matchedText;
  final String? aiSummary;

  SearchResultItem({
    required this.documentId,
    required this.filename,
    required this.documentCategory,
    required this.relevanceScore,
    required this.matchedText,
    this.aiSummary,
  });

  factory SearchResultItem.fromJson(Map<String, dynamic> json) =>
      SearchResultItem(
        documentId: json['document_id'] as String,
        filename: json['filename'] as String,
        documentCategory: json['document_category'] as String,
        relevanceScore: (json['relevance_score'] as num).toDouble(),
        matchedText: json['matched_text'] as String,
        aiSummary: json['ai_summary'] as String?,
      );

  String get relevancePercent => '${(relevanceScore * 100).toStringAsFixed(0)}%';
}

class SearchResponse {
  final String query;
  final List<SearchResultItem> results;
  final String aiAnswer;

  SearchResponse({
    required this.query,
    required this.results,
    required this.aiAnswer,
  });

  factory SearchResponse.fromJson(Map<String, dynamic> json) => SearchResponse(
        query: json['query'] as String,
        results: (json['results'] as List)
            .map((r) => SearchResultItem.fromJson(r as Map<String, dynamic>))
            .toList(),
        aiAnswer: json['ai_answer'] as String,
      );
}

// ── Chat Models ──────────────────────────────────────────────────────────────

class ChatSource {
  final String documentId;
  final String filename;
  final String documentCategory;
  final String matchedText;

  ChatSource({
    required this.documentId,
    required this.filename,
    required this.documentCategory,
    required this.matchedText,
  });

  factory ChatSource.fromJson(Map<String, dynamic> json) => ChatSource(
        documentId: json['document_id'] as String,
        filename: json['filename'] as String,
        documentCategory: json['document_category'] as String,
        matchedText: json['matched_text'] as String,
      );
}

class ChatResponse {
  final String answer;
  final List<ChatSource> sources;

  ChatResponse({required this.answer, required this.sources});

  factory ChatResponse.fromJson(Map<String, dynamic> json) => ChatResponse(
        answer: json['answer'] as String,
        sources: (json['sources'] as List)
            .map((s) => ChatSource.fromJson(s as Map<String, dynamic>))
            .toList(),
      );
}

// ── Chat Message (local UI model) ────────────────────────────────────────────

class ChatMessage {
  final String text;
  final bool isUser;
  final List<ChatSource> sources;
  final DateTime timestamp;

  ChatMessage({
    required this.text,
    required this.isUser,
    this.sources = const [],
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();
}
