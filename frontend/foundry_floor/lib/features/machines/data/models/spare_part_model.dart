import 'package:freezed_annotation/freezed_annotation.dart';

part 'spare_part_model.freezed.dart';
part 'spare_part_model.g.dart';

@freezed
abstract class SparePartModel with _$SparePartModel {
  const factory SparePartModel({
    required String id,
    @JsonKey(name: 'part_number') required String partNumber,
    required String name,
    String? category,
    @JsonKey(name: 'quantity_in_stock') @Default(0) int quantityInStock,
    @JsonKey(name: 'min_stock_level') @Default(1) int minStockLevel,
    @JsonKey(name: 'unit_of_measure') @Default('Pcs') String unitOfMeasure,
    @JsonKey(name: 'storage_location') String? storageLocation,
    @JsonKey(name: 'unit_cost') @Default(0.0) double unitCost,
    @JsonKey(name: 'supplier_name') String? supplierName,
    @JsonKey(name: 'supplier_contact') String? supplierContact,
    @JsonKey(name: 'compatible_machine_ids') @Default([]) List<String> compatibleMachineIds,
    String? specification,
    String? notes,
    @JsonKey(name: 'image_url') String? imageUrl,
    @JsonKey(name: 'is_low_stock') @Default(false) bool isLowStock,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
  }) = _SparePartModel;

  factory SparePartModel.fromJson(Map<String, dynamic> json) =>
      _$SparePartModelFromJson(json);
}

@freezed
abstract class SparePartListResponse with _$SparePartListResponse {
  const factory SparePartListResponse({
    required int count,
    @JsonKey(name: 'low_stock_count') @Default(0) int lowStockCount,
    @JsonKey(name: 'spare_parts') required List<SparePartModel> spareParts,
  }) = _SparePartListResponse;

  factory SparePartListResponse.fromJson(Map<String, dynamic> json) =>
      _$SparePartListResponseFromJson(json);
}
