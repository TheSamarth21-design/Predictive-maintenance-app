// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vendor_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VendorModel _$VendorModelFromJson(Map<String, dynamic> json) => _VendorModel(
  id: json['id'] as String,
  name: json['name'] as String,
  phone: json['phone'] as String?,
  email: json['email'] as String?,
  address: json['address'] as String?,
  gstNumber: json['gst_number'] as String?,
  emergencyContact: json['emergency_contact'] as String?,
  productsSupplied: json['products_supplied'] as String?,
  machinesSupported: json['machines_supported'] as String?,
  warrantyNotes: json['warranty_notes'] as String?,
  purchaseNotes: json['purchase_notes'] as String?,
  createdAt: json['created_at'] as String?,
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$VendorModelToJson(_VendorModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'phone': instance.phone,
      'email': instance.email,
      'address': instance.address,
      'gst_number': instance.gstNumber,
      'emergency_contact': instance.emergencyContact,
      'products_supplied': instance.productsSupplied,
      'machines_supported': instance.machinesSupported,
      'warranty_notes': instance.warrantyNotes,
      'purchase_notes': instance.purchaseNotes,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

_VendorListResponseModel _$VendorListResponseModelFromJson(
  Map<String, dynamic> json,
) => _VendorListResponseModel(
  vendors: (json['vendors'] as List<dynamic>)
      .map((e) => VendorModel.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: (json['total'] as num).toInt(),
);

Map<String, dynamic> _$VendorListResponseModelToJson(
  _VendorListResponseModel instance,
) => <String, dynamic>{'vendors': instance.vendors, 'total': instance.total};
