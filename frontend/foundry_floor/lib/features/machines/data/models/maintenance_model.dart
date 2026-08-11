import 'package:freezed_annotation/freezed_annotation.dart';

part 'maintenance_model.freezed.dart';
part 'maintenance_model.g.dart';

@freezed
abstract class MaintenanceRecordModel with _$MaintenanceRecordModel {
  const factory MaintenanceRecordModel({
    required String id,
    @JsonKey(name: 'machine_id') required String machineId,
    required String title,
    @JsonKey(name: 'maintenance_type') @Default('Preventive') String maintenanceType,
    String? description,
    @JsonKey(name: 'root_cause') String? rootCause,
    @JsonKey(name: 'technician_name') String? technicianName,
    @JsonKey(name: 'downtime_hours') @Default(0.0) double downtimeHours,
    @Default(0.0) double cost,
    @Default('Completed') String status,
    @JsonKey(name: 'parts_replaced') @Default([]) List<dynamic> partsReplaced,
    String? notes,
    @JsonKey(name: 'performed_at') String? performedAt,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
  }) = _MaintenanceRecordModel;

  factory MaintenanceRecordModel.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceRecordModelFromJson(json);
}

@freezed
abstract class MaintenanceRecordListResponse with _$MaintenanceRecordListResponse {
  const factory MaintenanceRecordListResponse({
    required int count,
    required List<MaintenanceRecordModel> records,
  }) = _MaintenanceRecordListResponse;

  factory MaintenanceRecordListResponse.fromJson(Map<String, dynamic> json) =>
      _$MaintenanceRecordListResponseFromJson(json);
}
