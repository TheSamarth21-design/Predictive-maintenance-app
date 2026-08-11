// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'spare_part_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SparePartModel _$SparePartModelFromJson(Map<String, dynamic> json) =>
    _SparePartModel(
      id: json['id'] as String,
      partNumber: json['part_number'] as String,
      name: json['name'] as String,
      category: json['category'] as String?,
      quantityInStock: (json['quantity_in_stock'] as num?)?.toInt() ?? 0,
      minStockLevel: (json['min_stock_level'] as num?)?.toInt() ?? 1,
      unitOfMeasure: json['unit_of_measure'] as String? ?? 'Pcs',
      storageLocation: json['storage_location'] as String?,
      unitCost: (json['unit_cost'] as num?)?.toDouble() ?? 0.0,
      supplierName: json['supplier_name'] as String?,
      supplierContact: json['supplier_contact'] as String?,
      compatibleMachineIds:
          (json['compatible_machine_ids'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      specification: json['specification'] as String?,
      notes: json['notes'] as String?,
      imageUrl: json['image_url'] as String?,
      isLowStock: json['is_low_stock'] as bool? ?? false,
      createdAt: json['created_at'] as String?,
      updatedAt: json['updated_at'] as String?,
    );

Map<String, dynamic> _$SparePartModelToJson(_SparePartModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'part_number': instance.partNumber,
      'name': instance.name,
      'category': instance.category,
      'quantity_in_stock': instance.quantityInStock,
      'min_stock_level': instance.minStockLevel,
      'unit_of_measure': instance.unitOfMeasure,
      'storage_location': instance.storageLocation,
      'unit_cost': instance.unitCost,
      'supplier_name': instance.supplierName,
      'supplier_contact': instance.supplierContact,
      'compatible_machine_ids': instance.compatibleMachineIds,
      'specification': instance.specification,
      'notes': instance.notes,
      'image_url': instance.imageUrl,
      'is_low_stock': instance.isLowStock,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

_SparePartListResponse _$SparePartListResponseFromJson(
  Map<String, dynamic> json,
) => _SparePartListResponse(
  count: (json['count'] as num).toInt(),
  lowStockCount: (json['low_stock_count'] as num?)?.toInt() ?? 0,
  spareParts: (json['spare_parts'] as List<dynamic>)
      .map((e) => SparePartModel.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$SparePartListResponseToJson(
  _SparePartListResponse instance,
) => <String, dynamic>{
  'count': instance.count,
  'low_stock_count': instance.lowStockCount,
  'spare_parts': instance.spareParts,
};
