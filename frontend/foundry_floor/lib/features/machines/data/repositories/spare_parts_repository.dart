import '../models/spare_part_model.dart';
import '../services/spare_parts_api_service.dart';

class SparePartsRepository {
  SparePartsRepository({SparePartsApiService? apiService})
      : _api = apiService ?? SparePartsApiService();

  final SparePartsApiService _api;

  Future<SparePartListResponse> fetchSpareParts({
    String? category,
    bool lowStockOnly = false,
    String? machineId,
    String? search,
  }) {
    return _api.getSpareParts(
      category: category,
      lowStockOnly: lowStockOnly,
      machineId: machineId,
      search: search,
    );
  }

  Future<SparePartModel> fetchSparePartById(String id) {
    return _api.getSparePartById(id);
  }

  Future<SparePartModel> createSparePart(Map<String, dynamic> data) {
    return _api.createSparePart(data);
  }

  Future<SparePartModel> updateSparePart(String id, Map<String, dynamic> data) {
    return _api.updateSparePart(id, data);
  }

  Future<void> deleteSparePart(String id) {
    return _api.deleteSparePart(id);
  }
}
