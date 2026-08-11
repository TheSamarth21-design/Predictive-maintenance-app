// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vendor_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VendorModel {

 String get id; String get name; String? get phone; String? get email; String? get address;@JsonKey(name: 'gst_number') String? get gstNumber;@JsonKey(name: 'emergency_contact') String? get emergencyContact;@JsonKey(name: 'products_supplied') String? get productsSupplied;@JsonKey(name: 'machines_supported') String? get machinesSupported;@JsonKey(name: 'warranty_notes') String? get warrantyNotes;@JsonKey(name: 'purchase_notes') String? get purchaseNotes;@JsonKey(name: 'created_at') String? get createdAt;@JsonKey(name: 'updated_at') String? get updatedAt;
/// Create a copy of VendorModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VendorModelCopyWith<VendorModel> get copyWith => _$VendorModelCopyWithImpl<VendorModel>(this as VendorModel, _$identity);

  /// Serializes this VendorModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VendorModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.address, address) || other.address == address)&&(identical(other.gstNumber, gstNumber) || other.gstNumber == gstNumber)&&(identical(other.emergencyContact, emergencyContact) || other.emergencyContact == emergencyContact)&&(identical(other.productsSupplied, productsSupplied) || other.productsSupplied == productsSupplied)&&(identical(other.machinesSupported, machinesSupported) || other.machinesSupported == machinesSupported)&&(identical(other.warrantyNotes, warrantyNotes) || other.warrantyNotes == warrantyNotes)&&(identical(other.purchaseNotes, purchaseNotes) || other.purchaseNotes == purchaseNotes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,phone,email,address,gstNumber,emergencyContact,productsSupplied,machinesSupported,warrantyNotes,purchaseNotes,createdAt,updatedAt);

@override
String toString() {
  return 'VendorModel(id: $id, name: $name, phone: $phone, email: $email, address: $address, gstNumber: $gstNumber, emergencyContact: $emergencyContact, productsSupplied: $productsSupplied, machinesSupported: $machinesSupported, warrantyNotes: $warrantyNotes, purchaseNotes: $purchaseNotes, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $VendorModelCopyWith<$Res>  {
  factory $VendorModelCopyWith(VendorModel value, $Res Function(VendorModel) _then) = _$VendorModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? phone, String? email, String? address,@JsonKey(name: 'gst_number') String? gstNumber,@JsonKey(name: 'emergency_contact') String? emergencyContact,@JsonKey(name: 'products_supplied') String? productsSupplied,@JsonKey(name: 'machines_supported') String? machinesSupported,@JsonKey(name: 'warranty_notes') String? warrantyNotes,@JsonKey(name: 'purchase_notes') String? purchaseNotes,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'updated_at') String? updatedAt
});




}
/// @nodoc
class _$VendorModelCopyWithImpl<$Res>
    implements $VendorModelCopyWith<$Res> {
  _$VendorModelCopyWithImpl(this._self, this._then);

  final VendorModel _self;
  final $Res Function(VendorModel) _then;

/// Create a copy of VendorModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? phone = freezed,Object? email = freezed,Object? address = freezed,Object? gstNumber = freezed,Object? emergencyContact = freezed,Object? productsSupplied = freezed,Object? machinesSupported = freezed,Object? warrantyNotes = freezed,Object? purchaseNotes = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,gstNumber: freezed == gstNumber ? _self.gstNumber : gstNumber // ignore: cast_nullable_to_non_nullable
as String?,emergencyContact: freezed == emergencyContact ? _self.emergencyContact : emergencyContact // ignore: cast_nullable_to_non_nullable
as String?,productsSupplied: freezed == productsSupplied ? _self.productsSupplied : productsSupplied // ignore: cast_nullable_to_non_nullable
as String?,machinesSupported: freezed == machinesSupported ? _self.machinesSupported : machinesSupported // ignore: cast_nullable_to_non_nullable
as String?,warrantyNotes: freezed == warrantyNotes ? _self.warrantyNotes : warrantyNotes // ignore: cast_nullable_to_non_nullable
as String?,purchaseNotes: freezed == purchaseNotes ? _self.purchaseNotes : purchaseNotes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [VendorModel].
extension VendorModelPatterns on VendorModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VendorModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VendorModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VendorModel value)  $default,){
final _that = this;
switch (_that) {
case _VendorModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VendorModel value)?  $default,){
final _that = this;
switch (_that) {
case _VendorModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? phone,  String? email,  String? address, @JsonKey(name: 'gst_number')  String? gstNumber, @JsonKey(name: 'emergency_contact')  String? emergencyContact, @JsonKey(name: 'products_supplied')  String? productsSupplied, @JsonKey(name: 'machines_supported')  String? machinesSupported, @JsonKey(name: 'warranty_notes')  String? warrantyNotes, @JsonKey(name: 'purchase_notes')  String? purchaseNotes, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VendorModel() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.email,_that.address,_that.gstNumber,_that.emergencyContact,_that.productsSupplied,_that.machinesSupported,_that.warrantyNotes,_that.purchaseNotes,_that.createdAt,_that.updatedAt);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? phone,  String? email,  String? address, @JsonKey(name: 'gst_number')  String? gstNumber, @JsonKey(name: 'emergency_contact')  String? emergencyContact, @JsonKey(name: 'products_supplied')  String? productsSupplied, @JsonKey(name: 'machines_supported')  String? machinesSupported, @JsonKey(name: 'warranty_notes')  String? warrantyNotes, @JsonKey(name: 'purchase_notes')  String? purchaseNotes, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _VendorModel():
return $default(_that.id,_that.name,_that.phone,_that.email,_that.address,_that.gstNumber,_that.emergencyContact,_that.productsSupplied,_that.machinesSupported,_that.warrantyNotes,_that.purchaseNotes,_that.createdAt,_that.updatedAt);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? phone,  String? email,  String? address, @JsonKey(name: 'gst_number')  String? gstNumber, @JsonKey(name: 'emergency_contact')  String? emergencyContact, @JsonKey(name: 'products_supplied')  String? productsSupplied, @JsonKey(name: 'machines_supported')  String? machinesSupported, @JsonKey(name: 'warranty_notes')  String? warrantyNotes, @JsonKey(name: 'purchase_notes')  String? purchaseNotes, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _VendorModel() when $default != null:
return $default(_that.id,_that.name,_that.phone,_that.email,_that.address,_that.gstNumber,_that.emergencyContact,_that.productsSupplied,_that.machinesSupported,_that.warrantyNotes,_that.purchaseNotes,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VendorModel implements VendorModel {
  const _VendorModel({required this.id, required this.name, this.phone, this.email, this.address, @JsonKey(name: 'gst_number') this.gstNumber, @JsonKey(name: 'emergency_contact') this.emergencyContact, @JsonKey(name: 'products_supplied') this.productsSupplied, @JsonKey(name: 'machines_supported') this.machinesSupported, @JsonKey(name: 'warranty_notes') this.warrantyNotes, @JsonKey(name: 'purchase_notes') this.purchaseNotes, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt});
  factory _VendorModel.fromJson(Map<String, dynamic> json) => _$VendorModelFromJson(json);

@override final  String id;
@override final  String name;
@override final  String? phone;
@override final  String? email;
@override final  String? address;
@override@JsonKey(name: 'gst_number') final  String? gstNumber;
@override@JsonKey(name: 'emergency_contact') final  String? emergencyContact;
@override@JsonKey(name: 'products_supplied') final  String? productsSupplied;
@override@JsonKey(name: 'machines_supported') final  String? machinesSupported;
@override@JsonKey(name: 'warranty_notes') final  String? warrantyNotes;
@override@JsonKey(name: 'purchase_notes') final  String? purchaseNotes;
@override@JsonKey(name: 'created_at') final  String? createdAt;
@override@JsonKey(name: 'updated_at') final  String? updatedAt;

/// Create a copy of VendorModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VendorModelCopyWith<_VendorModel> get copyWith => __$VendorModelCopyWithImpl<_VendorModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VendorModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VendorModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.phone, phone) || other.phone == phone)&&(identical(other.email, email) || other.email == email)&&(identical(other.address, address) || other.address == address)&&(identical(other.gstNumber, gstNumber) || other.gstNumber == gstNumber)&&(identical(other.emergencyContact, emergencyContact) || other.emergencyContact == emergencyContact)&&(identical(other.productsSupplied, productsSupplied) || other.productsSupplied == productsSupplied)&&(identical(other.machinesSupported, machinesSupported) || other.machinesSupported == machinesSupported)&&(identical(other.warrantyNotes, warrantyNotes) || other.warrantyNotes == warrantyNotes)&&(identical(other.purchaseNotes, purchaseNotes) || other.purchaseNotes == purchaseNotes)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,name,phone,email,address,gstNumber,emergencyContact,productsSupplied,machinesSupported,warrantyNotes,purchaseNotes,createdAt,updatedAt);

@override
String toString() {
  return 'VendorModel(id: $id, name: $name, phone: $phone, email: $email, address: $address, gstNumber: $gstNumber, emergencyContact: $emergencyContact, productsSupplied: $productsSupplied, machinesSupported: $machinesSupported, warrantyNotes: $warrantyNotes, purchaseNotes: $purchaseNotes, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$VendorModelCopyWith<$Res> implements $VendorModelCopyWith<$Res> {
  factory _$VendorModelCopyWith(_VendorModel value, $Res Function(_VendorModel) _then) = __$VendorModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? phone, String? email, String? address,@JsonKey(name: 'gst_number') String? gstNumber,@JsonKey(name: 'emergency_contact') String? emergencyContact,@JsonKey(name: 'products_supplied') String? productsSupplied,@JsonKey(name: 'machines_supported') String? machinesSupported,@JsonKey(name: 'warranty_notes') String? warrantyNotes,@JsonKey(name: 'purchase_notes') String? purchaseNotes,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'updated_at') String? updatedAt
});




}
/// @nodoc
class __$VendorModelCopyWithImpl<$Res>
    implements _$VendorModelCopyWith<$Res> {
  __$VendorModelCopyWithImpl(this._self, this._then);

  final _VendorModel _self;
  final $Res Function(_VendorModel) _then;

/// Create a copy of VendorModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? phone = freezed,Object? email = freezed,Object? address = freezed,Object? gstNumber = freezed,Object? emergencyContact = freezed,Object? productsSupplied = freezed,Object? machinesSupported = freezed,Object? warrantyNotes = freezed,Object? purchaseNotes = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_VendorModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,phone: freezed == phone ? _self.phone : phone // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,address: freezed == address ? _self.address : address // ignore: cast_nullable_to_non_nullable
as String?,gstNumber: freezed == gstNumber ? _self.gstNumber : gstNumber // ignore: cast_nullable_to_non_nullable
as String?,emergencyContact: freezed == emergencyContact ? _self.emergencyContact : emergencyContact // ignore: cast_nullable_to_non_nullable
as String?,productsSupplied: freezed == productsSupplied ? _self.productsSupplied : productsSupplied // ignore: cast_nullable_to_non_nullable
as String?,machinesSupported: freezed == machinesSupported ? _self.machinesSupported : machinesSupported // ignore: cast_nullable_to_non_nullable
as String?,warrantyNotes: freezed == warrantyNotes ? _self.warrantyNotes : warrantyNotes // ignore: cast_nullable_to_non_nullable
as String?,purchaseNotes: freezed == purchaseNotes ? _self.purchaseNotes : purchaseNotes // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$VendorListResponseModel {

 List<VendorModel> get vendors; int get total;
/// Create a copy of VendorListResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VendorListResponseModelCopyWith<VendorListResponseModel> get copyWith => _$VendorListResponseModelCopyWithImpl<VendorListResponseModel>(this as VendorListResponseModel, _$identity);

  /// Serializes this VendorListResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VendorListResponseModel&&const DeepCollectionEquality().equals(other.vendors, vendors)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(vendors),total);

@override
String toString() {
  return 'VendorListResponseModel(vendors: $vendors, total: $total)';
}


}

/// @nodoc
abstract mixin class $VendorListResponseModelCopyWith<$Res>  {
  factory $VendorListResponseModelCopyWith(VendorListResponseModel value, $Res Function(VendorListResponseModel) _then) = _$VendorListResponseModelCopyWithImpl;
@useResult
$Res call({
 List<VendorModel> vendors, int total
});




}
/// @nodoc
class _$VendorListResponseModelCopyWithImpl<$Res>
    implements $VendorListResponseModelCopyWith<$Res> {
  _$VendorListResponseModelCopyWithImpl(this._self, this._then);

  final VendorListResponseModel _self;
  final $Res Function(VendorListResponseModel) _then;

/// Create a copy of VendorListResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? vendors = null,Object? total = null,}) {
  return _then(_self.copyWith(
vendors: null == vendors ? _self.vendors : vendors // ignore: cast_nullable_to_non_nullable
as List<VendorModel>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [VendorListResponseModel].
extension VendorListResponseModelPatterns on VendorListResponseModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VendorListResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VendorListResponseModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VendorListResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _VendorListResponseModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VendorListResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _VendorListResponseModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<VendorModel> vendors,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VendorListResponseModel() when $default != null:
return $default(_that.vendors,_that.total);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<VendorModel> vendors,  int total)  $default,) {final _that = this;
switch (_that) {
case _VendorListResponseModel():
return $default(_that.vendors,_that.total);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<VendorModel> vendors,  int total)?  $default,) {final _that = this;
switch (_that) {
case _VendorListResponseModel() when $default != null:
return $default(_that.vendors,_that.total);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VendorListResponseModel implements VendorListResponseModel {
  const _VendorListResponseModel({required final  List<VendorModel> vendors, required this.total}): _vendors = vendors;
  factory _VendorListResponseModel.fromJson(Map<String, dynamic> json) => _$VendorListResponseModelFromJson(json);

 final  List<VendorModel> _vendors;
@override List<VendorModel> get vendors {
  if (_vendors is EqualUnmodifiableListView) return _vendors;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_vendors);
}

@override final  int total;

/// Create a copy of VendorListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VendorListResponseModelCopyWith<_VendorListResponseModel> get copyWith => __$VendorListResponseModelCopyWithImpl<_VendorListResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VendorListResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _VendorListResponseModel&&const DeepCollectionEquality().equals(other._vendors, _vendors)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_vendors),total);

@override
String toString() {
  return 'VendorListResponseModel(vendors: $vendors, total: $total)';
}


}

/// @nodoc
abstract mixin class _$VendorListResponseModelCopyWith<$Res> implements $VendorListResponseModelCopyWith<$Res> {
  factory _$VendorListResponseModelCopyWith(_VendorListResponseModel value, $Res Function(_VendorListResponseModel) _then) = __$VendorListResponseModelCopyWithImpl;
@override @useResult
$Res call({
 List<VendorModel> vendors, int total
});




}
/// @nodoc
class __$VendorListResponseModelCopyWithImpl<$Res>
    implements _$VendorListResponseModelCopyWith<$Res> {
  __$VendorListResponseModelCopyWithImpl(this._self, this._then);

  final _VendorListResponseModel _self;
  final $Res Function(_VendorListResponseModel) _then;

/// Create a copy of VendorListResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? vendors = null,Object? total = null,}) {
  return _then(_VendorListResponseModel(
vendors: null == vendors ? _self._vendors : vendors // ignore: cast_nullable_to_non_nullable
as List<VendorModel>,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
