import '../models/vendor_model.dart';
import '../services/vendor_api_service.dart';

class VendorRepository {
  final VendorApiService _apiService;

  VendorRepository({VendorApiService? apiService})
      : _apiService = apiService ?? VendorApiService();

  Future<VendorListResponseModel> fetchVendors({String? search, int limit = 50, int offset = 0}) {
    return _apiService.fetchVendors(search: search, limit: limit, offset: offset);
  }

  Future<VendorModel> fetchVendorById(String id) {
    return _apiService.fetchVendorById(id);
  }

  Future<VendorModel> createVendor(Map<String, dynamic> data) {
    return _apiService.createVendor(data);
  }

  Future<VendorModel> updateVendor(String id, Map<String, dynamic> data) {
    return _apiService.updateVendor(id, data);
  }

  Future<void> deleteVendor(String id) {
    return _apiService.deleteVendor(id);
  }
}
