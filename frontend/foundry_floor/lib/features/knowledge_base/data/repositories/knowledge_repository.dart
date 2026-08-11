import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';

import '../../../../core/api/api_constants.dart';
import '../../../../core/api/dio_client.dart';
import '../models/kb_models.dart';
import '../models/universal_search_model.dart';

/// Repository for Knowledge Base & Universal Industrial Search API operations.
class KnowledgeRepository {
  KnowledgeRepository({Dio? dio}) : _dio = dio ?? DioClient().dio;

  final Dio _dio;

  // ── Upload Document ──────────────────────────────────────────────

  Future<KBDocument> uploadDocument(PlatformFile file, {String? machineId}) async {
    MultipartFile multipartFile;

    if (file.bytes != null) {
      multipartFile = MultipartFile.fromBytes(
        file.bytes!,
        filename: file.name,
      );
    } else if (file.path != null && file.path!.isNotEmpty) {
      multipartFile = await MultipartFile.fromFile(
        file.path!,
        filename: file.name,
      );
    } else {
      throw Exception('Selected file has no content or path.');
    }

    final queryParams = <String, dynamic>{};
    if (machineId != null && machineId.isNotEmpty) {
      queryParams['machine_id'] = machineId;
    }

    final formData = FormData.fromMap({'file': multipartFile});

    final response = await _dio.post(
      ApiConstants.knowledgeUpload,
      data: formData,
      queryParameters: queryParams,
      options: Options(
        contentType: 'multipart/form-data',
        receiveTimeout: const Duration(minutes: 5),
        sendTimeout: const Duration(minutes: 5),
      ),
    );

    return KBDocument.fromJson(response.data as Map<String, dynamic>);
  }

  // ── List Documents ───────────────────────────────────────────────

  Future<KBDocumentListResponse> fetchDocuments({
    String? category,
    String? status,
    String? machineId,
    String? search,
  }) async {
    final queryParams = <String, dynamic>{};
    if (category != null) queryParams['category'] = category;
    if (status != null) queryParams['status_filter'] = status;
    if (machineId != null) queryParams['machine_id'] = machineId;
    if (search != null) queryParams['search'] = search;

    final response = await _dio.get(
      ApiConstants.knowledgeDocuments,
      queryParameters: queryParams,
    );

    return KBDocumentListResponse.fromJson(
        response.data as Map<String, dynamic>);
  }

  // ── Get Document Detail ──────────────────────────────────────────

  Future<KBDocument> fetchDocumentById(String id) async {
    final response =
        await _dio.get(ApiConstants.knowledgeDocumentById(id));
    return KBDocument.fromJson(response.data as Map<String, dynamic>);
  }

  // ── Delete Document ──────────────────────────────────────────────

  Future<void> deleteDocument(String id) async {
    await _dio.delete(ApiConstants.knowledgeDocumentById(id));
  }

  // ── Stats ────────────────────────────────────────────────────────

  Future<KBStats> fetchStats() async {
    final response = await _dio.get(ApiConstants.knowledgeStats);
    return KBStats.fromJson(response.data as Map<String, dynamic>);
  }

  // ── Semantic Search ──────────────────────────────────────────────

  Future<SearchResponse> search(String query, {int topK = 5}) async {
    final response = await _dio.post(
      ApiConstants.knowledgeSearch,
      data: {'query': query, 'top_k': topK},
      options: Options(receiveTimeout: const Duration(minutes: 2)),
    );
    return SearchResponse.fromJson(response.data as Map<String, dynamic>);
  }

  // ── Universal Multi-Domain Industrial Search ──────────────────────

  Future<UniversalSearchResponseModel> universalSearch(String query, {int topK = 10}) async {
    final response = await _dio.post(
      ApiConstants.universalSearch,
      data: {'query': query, 'top_k': topK},
      options: Options(receiveTimeout: const Duration(minutes: 2)),
    );
    return UniversalSearchResponseModel.fromJson(response.data as Map<String, dynamic>);
  }

  // ── AI Chat ──────────────────────────────────────────────────────

  Future<ChatResponse> chat(String message) async {
    final response = await _dio.post(
      ApiConstants.knowledgeChat,
      data: {'message': message},
      options: Options(receiveTimeout: const Duration(minutes: 2)),
    );
    return ChatResponse.fromJson(response.data as Map<String, dynamic>);
  }
}
