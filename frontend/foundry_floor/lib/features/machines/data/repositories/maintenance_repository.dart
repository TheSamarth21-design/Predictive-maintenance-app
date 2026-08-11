import '../models/maintenance_model.dart';
import '../services/maintenance_api_service.dart';

class MaintenanceRepository {
  MaintenanceRepository({MaintenanceApiService? apiService})
      : _api = apiService ?? MaintenanceApiService();

  final MaintenanceApiService _api;

  Future<MaintenanceRecordListResponse> fetchRecords({
    String? machineId,
    String? maintenanceType,
    String? statusFilter,
    String? search,
  }) {
    return _api.getMaintenanceRecords(
      machineId: machineId,
      maintenanceType: maintenanceType,
      statusFilter: statusFilter,
      search: search,
    );
  }

  Future<Map<String, dynamic>> fetchStats() {
    return _api.getMaintenanceStats();
  }

  Future<MaintenanceRecordModel> createRecord(Map<String, dynamic> data) {
    return _api.createMaintenanceRecord(data);
  }

  Future<MaintenanceRecordModel> updateRecord(String id, Map<String, dynamic> data) {
    return _api.updateMaintenanceRecord(id, data);
  }

  Future<void> deleteRecord(String id) {
    return _api.deleteMaintenanceRecord(id);
  }
}
