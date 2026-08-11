import 'package:dio/dio.dart';

import '../../../../core/api/api_constants.dart';
import '../../../../core/api/dio_client.dart';
import '../models/maintenance_model.dart';

class MaintenanceApiService {
  final Dio _dio = DioClient().dio;

  Future<MaintenanceRecordListResponse> getMaintenanceRecords({
    String? machineId,
    String? maintenanceType,
    String? statusFilter,
    String? search,
  }) async {
    final queryParams = <String, dynamic>{};
    if (machineId != null) queryParams['machine_id'] = machineId;
    if (maintenanceType != null) queryParams['maintenance_type'] = maintenanceType;
    if (statusFilter != null) queryParams['status_filter'] = statusFilter;
    if (search != null && search.isNotEmpty) queryParams['search'] = search;

    final response = await _dio.get(
      ApiConstants.maintenance,
      queryParameters: queryParams,
    );
    return MaintenanceRecordListResponse.fromJson(response.data);
  }

  Future<Map<String, dynamic>> getMaintenanceStats() async {
    final response = await _dio.get(ApiConstants.maintenanceStats);
    return Map<String, dynamic>.from(response.data);
  }

  Future<MaintenanceRecordModel> createMaintenanceRecord(Map<String, dynamic> data) async {
    final response = await _dio.post(ApiConstants.maintenance, data: data);
    return MaintenanceRecordModel.fromJson(response.data);
  }

  Future<MaintenanceRecordModel> updateMaintenanceRecord(String id, Map<String, dynamic> data) async {
    final response = await _dio.put(ApiConstants.maintenanceById(id), data: data);
    return MaintenanceRecordModel.fromJson(response.data);
  }

  Future<void> deleteMaintenanceRecord(String id) async {
    await _dio.delete(ApiConstants.maintenanceById(id));
  }
}
