// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'maintenance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MaintenanceRecordModel _$MaintenanceRecordModelFromJson(
  Map<String, dynamic> json,
) => _MaintenanceRecordModel(
  id: json['id'] as String,
  machineId: json['machine_id'] as String,
  title: json['title'] as String,
  maintenanceType: json['maintenance_type'] as String? ?? 'Preventive',
  description: json['description'] as String?,
  rootCause: json['root_cause'] as String?,
  technicianName: json['technician_name'] as String?,
  downtimeHours: (json['downtime_hours'] as num?)?.toDouble() ?? 0.0,
  cost: (json['cost'] as num?)?.toDouble() ?? 0.0,
  status: json['status'] as String? ?? 'Completed',
  partsReplaced: json['parts_replaced'] as List<dynamic>? ?? const [],
  notes: json['notes'] as String?,
  performedAt: json['performed_at'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$MaintenanceRecordModelToJson(
  _MaintenanceRecordModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'machine_id': instance.machineId,
  'title': instance.title,
  'maintenance_type': instance.maintenanceType,
  'description': instance.description,
  'root_cause': instance.rootCause,
  'technician_name': instance.technicianName,
  'downtime_hours': instance.downtimeHours,
  'cost': instance.cost,
  'status': instance.status,
  'parts_replaced': instance.partsReplaced,
  'notes': instance.notes,
  'performed_at': instance.performedAt,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
};

_MaintenanceRecordListResponse _$MaintenanceRecordListResponseFromJson(
  Map<String, dynamic> json,
) => _MaintenanceRecordListResponse(
  count: (json['count'] as num).toInt(),
  records: (json['records'] as List<dynamic>)
      .map((e) => MaintenanceRecordModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MaintenanceRecordListResponseToJson(
  _MaintenanceRecordListResponse instance,
) => <String, dynamic>{'count': instance.count, 'records': instance.records};
