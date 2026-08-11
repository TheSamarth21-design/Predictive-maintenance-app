import 'dart:async';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/utils/file_picker_helper.dart';
import '../../data/models/kb_models.dart';
import '../../data/repositories/knowledge_repository.dart';

// ── Repository Provider ──────────────────────────────────────────────────────

final knowledgeRepoProvider = Provider((ref) => KnowledgeRepository());

// ── Document List ────────────────────────────────────────────────────────────

final documentListProvider =
    AsyncNotifierProvider<DocumentListNotifier, List<KBDocument>>(
  DocumentListNotifier.new,
);

class DocumentListNotifier extends AsyncNotifier<List<KBDocument>> {
  @override
  FutureOr<List<KBDocument>> build() async {
    final repo = ref.read(knowledgeRepoProvider);
    final response = await repo.fetchDocuments();
    return response.documents;
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      final repo = ref.read(knowledgeRepoProvider);
      final response = await repo.fetchDocuments();
      return response.documents;
    });
  }

  Future<KBDocument> uploadDocument(PlatformFile file, {String? machineId}) async {
    final repo = ref.read(knowledgeRepoProvider);
    final doc = await repo.uploadDocument(file, machineId: machineId);
    await refresh();
    return doc;
  }

  Future<void> deleteDocument(String id) async {
    final repo = ref.read(knowledgeRepoProvider);
    await repo.deleteDocument(id);
    await refresh();
  }
}

// ── Single Document Detail ───────────────────────────────────────────────────

final documentDetailProvider =
    FutureProvider.family<KBDocument, String>((ref, id) async {
  final repo = ref.read(knowledgeRepoProvider);
  return repo.fetchDocumentById(id);
});

// ── Knowledge Base Stats ─────────────────────────────────────────────────────

final kbStatsProvider = FutureProvider<KBStats>((ref) async {
  final repo = ref.read(knowledgeRepoProvider);
  return repo.fetchStats();
});

// ── Upload State ─────────────────────────────────────────────────────────────

enum UploadStatus { idle, picking, uploading, processing, completed, error }

class UploadState {
  final UploadStatus status;
  final String? fileName;
  final String? errorMessage;
  final KBDocument? uploadedDoc;

  const UploadState({
    this.status = UploadStatus.idle,
    this.fileName,
    this.errorMessage,
    this.uploadedDoc,
  });

  UploadState copyWith({
    UploadStatus? status,
    String? fileName,
    String? errorMessage,
    KBDocument? uploadedDoc,
  }) =>
      UploadState(
        status: status ?? this.status,
        fileName: fileName ?? this.fileName,
        errorMessage: errorMessage ?? this.errorMessage,
        uploadedDoc: uploadedDoc ?? this.uploadedDoc,
      );
}

class UploadNotifier extends Notifier<UploadState> {
  @override
  UploadState build() => const UploadState();

  Future<void> pickAndUpload({String? machineId}) async {
    state = state.copyWith(status: UploadStatus.picking);

    try {
      final file = await UniversalFilePicker.pickFile();

      if (file == null) {
        state = const UploadState(status: UploadStatus.idle);
        return;
      }
      state = state.copyWith(
        status: UploadStatus.uploading,
        fileName: file.name,
      );

      state = state.copyWith(status: UploadStatus.processing);
      final doc =
          await ref.read(documentListProvider.notifier).uploadDocument(file, machineId: machineId);

      state = state.copyWith(
        status: UploadStatus.completed,
        uploadedDoc: doc,
      );

      await Future.delayed(const Duration(seconds: 3));
      state = const UploadState(status: UploadStatus.idle);
    } catch (e) {
      state = state.copyWith(
        status: UploadStatus.error,
        errorMessage: e.toString(),
      );
    }
  }

  void reset() {
    state = const UploadState(status: UploadStatus.idle);
  }
}

final uploadStateProvider =
    NotifierProvider<UploadNotifier, UploadState>(
  UploadNotifier.new,
);

// ── Search ───────────────────────────────────────────────────────────────────

class SearchState {
  final bool isSearching;
  final SearchResponse? response;
  final String? error;

  const SearchState({
    this.isSearching = false,
    this.response,
    this.error,
  });
}

class SearchNotifier extends Notifier<SearchState> {
  @override
  SearchState build() => const SearchState();

  Future<void> search(String query) async {
    state = const SearchState(isSearching: true);

    try {
      final repo = ref.read(knowledgeRepoProvider);
      final response = await repo.search(query);
      state = SearchState(response: response);
    } catch (e) {
      state = SearchState(error: e.toString());
    }
  }

  void clear() {
    state = const SearchState();
  }
}

final searchStateProvider =
    NotifierProvider<SearchNotifier, SearchState>(
  SearchNotifier.new,
);

// ── Chat ─────────────────────────────────────────────────────────────────────

class ChatLoadingNotifier extends Notifier<bool> {
  @override
  bool build() => false;

  void set(bool value) => state = value;
}

final chatLoadingProvider =
    NotifierProvider<ChatLoadingNotifier, bool>(
  ChatLoadingNotifier.new,
);

class ChatNotifier extends Notifier<List<ChatMessage>> {
  @override
  List<ChatMessage> build() => [];

  Future<void> sendMessage(String message) async {
    state = [
      ...state,
      ChatMessage(text: message, isUser: true),
    ];

    ref.read(chatLoadingProvider.notifier).set(true);

    try {
      final repo = ref.read(knowledgeRepoProvider);
      final response = await repo.chat(message);

      state = [
        ...state,
        ChatMessage(
          text: response.answer,
          isUser: false,
          sources: response.sources,
        ),
      ];
    } catch (e) {
      state = [
        ...state,
        ChatMessage(
          text: 'Error: ${e.toString()}',
          isUser: false,
        ),
      ];
    }

    ref.read(chatLoadingProvider.notifier).set(false);
  }

  void clear() {
    state = [];
  }
}

final chatMessagesProvider =
    NotifierProvider<ChatNotifier, List<ChatMessage>>(
  ChatNotifier.new,
);
