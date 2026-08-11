import 'package:dio/dio.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/api/api_constants.dart';
import '../../../../core/api/dio_client.dart';
import '../models/machine_model.dart';

/// Typed API service for machine endpoints.
class MachineApiService {
  final Dio _dio = DioClient().dio;

  // ── List machines ──────────────────────────────────────────────────

  Future<MachineListResponse> getMachines({
    String? machineType,
    String? currentStatus,
    String? plant,
    String? search,
  }) async {
    final queryParams = <String, dynamic>{};
    if (machineType != null) queryParams['machine_type'] = machineType;
    if (currentStatus != null) queryParams['current_status'] = currentStatus;
    if (plant != null) queryParams['plant'] = plant;
    if (search != null && search.isNotEmpty) queryParams['search'] = search;

    final response = await _dio.get(
      ApiConstants.machines,
      queryParameters: queryParams,
    );
    return MachineListResponse.fromJson(response.data);
  }

  // ── Get single machine ─────────────────────────────────────────────

  Future<MachineModel> getMachineById(String id) async {
    final response = await _dio.get(ApiConstants.machineById(id));
    return MachineModel.fromJson(response.data);
  }

  // ── Create ─────────────────────────────────────────────────────────

  Future<MachineModel> createMachine(Map<String, dynamic> data) async {
    final response = await _dio.post(ApiConstants.machines, data: data);
    return MachineModel.fromJson(response.data);
  }

  // ── Update ─────────────────────────────────────────────────────────

  Future<MachineModel> updateMachine(String id, Map<String, dynamic> data) async {
    final response = await _dio.put(ApiConstants.machineById(id), data: data);
    return MachineModel.fromJson(response.data);
  }

  // ── Delete ─────────────────────────────────────────────────────────

  Future<void> deleteMachine(String id) async {
    await _dio.delete(ApiConstants.machineById(id));
  }

  // ── Machine documents ──────────────────────────────────────────────

  Future<List<Map<String, dynamic>>> getMachineDocuments(String id) async {
    final response = await _dio.get(ApiConstants.machineDocuments(id));
    final List docsJson = response.data['documents'] ?? [];
    return docsJson.cast<Map<String, dynamic>>();
  }

  // ── Upload image ───────────────────────────────────────────────────

  Future<String> uploadImage(XFile image) async {
    final bytes = await image.readAsBytes();
    final formData = FormData.fromMap({
      'file': MultipartFile.fromBytes(
        bytes,
        filename: image.name,
      ),
    });

    final response = await _dio.post(
      ApiConstants.uploadImage,
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
    return response.data['url'] as String;
  }
}
