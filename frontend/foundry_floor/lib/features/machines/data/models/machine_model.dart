import 'package:freezed_annotation/freezed_annotation.dart';

part 'machine_model.freezed.dart';
part 'machine_model.g.dart';

/// Status enum matching the backend MachineStatus.
enum MachineStatus {
  @JsonValue('Operational')
  operational,
  @JsonValue('Under Maintenance')
  underMaintenance,
  @JsonValue('Offline')
  offline;

  String get displayName {
    switch (this) {
      case MachineStatus.operational:
        return 'Operational';
      case MachineStatus.underMaintenance:
        return 'Under Maintenance';
      case MachineStatus.offline:
        return 'Offline';
    }
  }
}

/// Freezed data class mirroring the backend MachineRead schema.
@freezed
abstract class MachineModel with _$MachineModel {
  const factory MachineModel({
    required String id,
    required String name,
    @JsonKey(name: 'machine_id') required String machineId,
    @JsonKey(name: 'machine_type') required String machineType,
    String? manufacturer,
    String? model,
    @JsonKey(name: 'serial_number') String? serialNumber,
    @JsonKey(name: 'installation_date') String? installationDate,
    String? plant,
    String? department,
    String? location,
    String? capacity,
    @JsonKey(name: 'operating_hours') @Default(0) int operatingHours,
    @JsonKey(name: 'maintenance_frequency') String? maintenanceFrequency,
    @JsonKey(name: 'last_maintenance_date') String? lastMaintenanceDate,
    @JsonKey(name: 'next_maintenance_date') String? nextMaintenanceDate,
    @JsonKey(name: 'current_status') @Default(MachineStatus.operational) MachineStatus currentStatus,
    String? description,
    String? notes,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'custom_specs') @Default({}) Map<String, dynamic> customSpecs,
    @JsonKey(name: 'linked_documents_count') @Default(0) int linkedDocumentsCount,
    @JsonKey(name: 'maintenance_count') @Default(0) int maintenanceCount,
    @JsonKey(name: 'qr_payload') String? qrPayload,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
  }) = _MachineModel;

  factory MachineModel.fromJson(Map<String, dynamic> json) =>
      _$MachineModelFromJson(json);
}

/// Wrapper for the list endpoint response.
@freezed
abstract class MachineListResponse with _$MachineListResponse {
  const factory MachineListResponse({
    required int count,
    required List<MachineModel> machines,
  }) = _MachineListResponse;

  factory MachineListResponse.fromJson(Map<String, dynamic> json) =>
      _$MachineListResponseFromJson(json);
}
