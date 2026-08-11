import 'package:freezed_annotation/freezed_annotation.dart';

part 'vendor_model.freezed.dart';
part 'vendor_model.g.dart';

@freezed
abstract class VendorModel with _$VendorModel {
  const factory VendorModel({
    required String id,
    required String name,
    String? phone,
    String? email,
    String? address,
    @JsonKey(name: 'gst_number') String? gstNumber,
    @JsonKey(name: 'emergency_contact') String? emergencyContact,
    @JsonKey(name: 'products_supplied') String? productsSupplied,
    @JsonKey(name: 'machines_supported') String? machinesSupported,
    @JsonKey(name: 'warranty_notes') String? warrantyNotes,
    @JsonKey(name: 'purchase_notes') String? purchaseNotes,
    @JsonKey(name: 'created_at') String? createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
  }) = _VendorModel;

  factory VendorModel.fromJson(Map<String, dynamic> json) =>
      _$VendorModelFromJson(json);
}

@freezed
abstract class VendorListResponseModel with _$VendorListResponseModel {
  const factory VendorListResponseModel({
    required List<VendorModel> vendors,
    required int total,
  }) = _VendorListResponseModel;

  factory VendorListResponseModel.fromJson(Map<String, dynamic> json) =>
      _$VendorListResponseModelFromJson(json);
}
