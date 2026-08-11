// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'machine_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MachineModel _$MachineModelFromJson(Map<String, dynamic> json) =>
    _MachineModel(
      id: json['id'] as String,
      name: json['name'] as String,
      machineId: json['machine_id'] as String,
      machineType: json['machine_type'] as String,
      manufacturer: json['manufacturer'] as String?,
      model: json['model'] as String?,
      serialNumber: json['serial_number'] as String?,
      installationDate: json['installation_date'] as String?,
      plant: json['plant'] as String?,
      department: json['department'] as String?,
      location: json['location'] as String?,
      capacity: json['capacity'] as String?,
      operatingHours: (json['operating_hours'] as num?)?.toInt() ?? 0,
      maintenanceFrequency: json['maintenance_frequency'] as String?,
      lastMaintenanceDate: json['last_maintenance_date'] as String?,
      nextMaintenanceDate: json['next_maintenance_date'] as String?,
      currentStatus:
          $enumDecodeNullable(_$MachineStatusEnumMap, json['current_status']) ??
          MachineStatus.operational,
      description: json['description'] as String?,
      notes: json['notes'] as String?,
      imageUrl: json['image_url'] as String?,
      customSpecs: json['custom_specs'] as Map<String, dynamic>? ?? const {},
      linkedDocumentsCount:
          (json['linked_documents_count'] as num?)?.toInt() ?? 0,
      maintenanceCount: (json['maintenance_count'] as num?)?.toInt() ?? 0,
      qrPayload: json['qr_payload'] as String?,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$MachineModelToJson(_MachineModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'machine_id': instance.machineId,
      'machine_type': instance.machineType,
      'manufacturer': instance.manufacturer,
      'model': instance.model,
      'serial_number': instance.serialNumber,
      'installation_date': instance.installationDate,
      'plant': instance.plant,
      'department': instance.department,
      'location': instance.location,
      'capacity': instance.capacity,
      'operating_hours': instance.operatingHours,
      'maintenance_frequency': instance.maintenanceFrequency,
      'last_maintenance_date': instance.lastMaintenanceDate,
      'next_maintenance_date': instance.nextMaintenanceDate,
      'current_status': _$MachineStatusEnumMap[instance.currentStatus]!,
      'description': instance.description,
      'notes': instance.notes,
      'image_url': instance.imageUrl,
      'custom_specs': instance.customSpecs,
      'linked_documents_count': instance.linkedDocumentsCount,
      'maintenance_count': instance.maintenanceCount,
      'qr_payload': instance.qrPayload,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

const _$MachineStatusEnumMap = {
  MachineStatus.operational: 'Operational',
  MachineStatus.underMaintenance: 'Under Maintenance',
  MachineStatus.offline: 'Offline',
};

_MachineListResponse _$MachineListResponseFromJson(Map<String, dynamic> json) =>
    _MachineListResponse(
      count: (json['count'] as num).toInt(),
      machines: (json['machines'] as List<dynamic>)
          .map((e) => MachineModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$MachineListResponseToJson(
  _MachineListResponse instance,
) => <String, dynamic>{'count': instance.count, 'machines': instance.machines};
