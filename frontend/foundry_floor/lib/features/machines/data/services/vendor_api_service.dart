import 'package:dio/dio.dart';

import '../../../../core/api/api_constants.dart';
import '../../../../core/api/dio_client.dart';
import '../models/vendor_model.dart';

class VendorApiService {
  final Dio _dio = DioClient().dio;

  Future<VendorListResponseModel> fetchVendors({String? search, int limit = 50, int offset = 0}) async {
    final queryParams = <String, dynamic>{'limit': limit, 'offset': offset};
    if (search != null && search.isNotEmpty) queryParams['search'] = search;

    final response = await _dio.get(ApiConstants.vendors, queryParameters: queryParams);
    return VendorListResponseModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<VendorModel> fetchVendorById(String id) async {
    final response = await _dio.get(ApiConstants.vendorById(id));
    return VendorModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<VendorModel> createVendor(Map<String, dynamic> data) async {
    final response = await _dio.post(ApiConstants.vendors, data: data);
    return VendorModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<VendorModel> updateVendor(String id, Map<String, dynamic> data) async {
    final response = await _dio.put(ApiConstants.vendorById(id), data: data);
    return VendorModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<void> deleteVendor(String id) async {
    await _dio.delete(ApiConstants.vendorById(id));
  }
}
