import 'package:image_picker/image_picker.dart';

import '../models/machine_model.dart';
import '../services/machine_api_service.dart';

/// Repository abstraction over [MachineApiService].
///
/// In Phase 2 this can layer in local caching, offline support,
/// or IoT data merging without touching the presentation layer.
class MachineRepository {
  MachineRepository({MachineApiService? apiService})
      : _api = apiService ?? MachineApiService();

  final MachineApiService _api;

  // ── Queries ────────────────────────────────────────────────────────

  Future<MachineListResponse> fetchMachines({
    String? machineType,
    String? currentStatus,
    String? plant,
    String? search,
  }) {
    return _api.getMachines(
      machineType: machineType,
      currentStatus: currentStatus,
      plant: plant,
      search: search,
    );
  }

  Future<MachineModel> fetchMachineById(String id) {
    return _api.getMachineById(id);
  }

  // ── Mutations ──────────────────────────────────────────────────────

  Future<MachineModel> createMachine(Map<String, dynamic> data) {
    return _api.createMachine(data);
  }

  Future<MachineModel> updateMachine(String id, Map<String, dynamic> data) {
    return _api.updateMachine(id, data);
  }

  Future<void> deleteMachine(String id) {
    return _api.deleteMachine(id);
  }

  Future<List<Map<String, dynamic>>> fetchMachineDocuments(String id) {
    return _api.getMachineDocuments(id);
  }

  Future<String> uploadImage(XFile image) {
    return _api.uploadImage(image);
  }
}
