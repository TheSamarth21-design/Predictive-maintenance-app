import 'package:dio/dio.dart';

import '../../../../core/api/api_constants.dart';
import '../../../../core/api/dio_client.dart';
import '../models/spare_part_model.dart';

class SparePartsApiService {
  final Dio _dio = DioClient().dio;

  Future<SparePartListResponse> getSpareParts({
    String? category,
    bool lowStockOnly = false,
    String? machineId,
    String? search,
  }) async {
    final queryParams = <String, dynamic>{};
    if (category != null) queryParams['category'] = category;
    if (lowStockOnly) queryParams['low_stock_only'] = true;
    if (machineId != null) queryParams['machine_id'] = machineId;
    if (search != null && search.isNotEmpty) queryParams['search'] = search;

    final response = await _dio.get(
      ApiConstants.spareParts,
      queryParameters: queryParams,
    );
    return SparePartListResponse.fromJson(response.data);
  }

  Future<SparePartModel> getSparePartById(String id) async {
    final response = await _dio.get(ApiConstants.sparePartById(id));
    return SparePartModel.fromJson(response.data);
  }

  Future<SparePartModel> createSparePart(Map<String, dynamic> data) async {
    final response = await _dio.post(ApiConstants.spareParts, data: data);
    return SparePartModel.fromJson(response.data);
  }

  Future<SparePartModel> updateSparePart(String id, Map<String, dynamic> data) async {
    final response = await _dio.put(ApiConstants.sparePartById(id), data: data);
    return SparePartModel.fromJson(response.data);
  }

  Future<void> deleteSparePart(String id) async {
    await _dio.delete(ApiConstants.sparePartById(id));
  }
}
