// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'spare_part_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SparePartModel {

 String get id;@JsonKey(name: 'part_number') String get partNumber; String get name; String? get category;@JsonKey(name: 'quantity_in_stock') int get quantityInStock;@JsonKey(name: 'min_stock_level') int get minStockLevel;@JsonKey(name: 'unit_of_measure') String get unitOfMeasure;@JsonKey(name: 'storage_location') String? get storageLocation;@JsonKey(name: 'unit_cost') double get unitCost;@JsonKey(name: 'supplier_name') String? get supplierName;@JsonKey(name: 'supplier_contact') String? get supplierContact;@JsonKey(name: 'compatible_machine_ids') List<String> get compatibleMachineIds; String? get specification; String? get notes;@JsonKey(name: 'image_url') String? get imageUrl;@JsonKey(name: 'is_low_stock') bool get isLowStock;@JsonKey(name: 'created_at') String? get createdAt;@JsonKey(name: 'updated_at') String? get updatedAt;
/// Create a copy of SparePartModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SparePartModelCopyWith<SparePartModel> get copyWith => _$SparePartModelCopyWithImpl<SparePartModel>(this as SparePartModel, _$identity);

  /// Serializes this SparePartModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SparePartModel&&(identical(other.id, id) || other.id == id)&&(identical(other.partNumber, partNumber) || other.partNumber == partNumber)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.quantityInStock, quantityInStock) || other.quantityInStock == quantityInStock)&&(identical(other.minStockLevel, minStockLevel) || other.minStockLevel == minStockLevel)&&(identical(other.unitOfMeasure, unitOfMeasure) || other.unitOfMeasure == unitOfMeasure)&&(identical(other.storageLocation, storageLocation) || other.storageLocation == storageLocation)&&(identical(other.unitCost, unitCost) || other.unitCost == unitCost)&&(identical(other.supplierName, supplierName) || other.supplierName == supplierName)&&(identical(other.supplierContact, supplierContact) || other.supplierContact == supplierContact)&&const DeepCollectionEquality().equals(other.compatibleMachineIds, compatibleMachineIds)&&(identical(other.specification, specification) || other.specification == specification)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.isLowStock, isLowStock) || other.isLowStock == isLowStock)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,partNumber,name,category,quantityInStock,minStockLevel,unitOfMeasure,storageLocation,unitCost,supplierName,supplierContact,const DeepCollectionEquality().hash(compatibleMachineIds),specification,notes,imageUrl,isLowStock,createdAt,updatedAt);

@override
String toString() {
  return 'SparePartModel(id: $id, partNumber: $partNumber, name: $name, category: $category, quantityInStock: $quantityInStock, minStockLevel: $minStockLevel, unitOfMeasure: $unitOfMeasure, storageLocation: $storageLocation, unitCost: $unitCost, supplierName: $supplierName, supplierContact: $supplierContact, compatibleMachineIds: $compatibleMachineIds, specification: $specification, notes: $notes, imageUrl: $imageUrl, isLowStock: $isLowStock, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $SparePartModelCopyWith<$Res>  {
  factory $SparePartModelCopyWith(SparePartModel value, $Res Function(SparePartModel) _then) = _$SparePartModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'part_number') String partNumber, String name, String? category,@JsonKey(name: 'quantity_in_stock') int quantityInStock,@JsonKey(name: 'min_stock_level') int minStockLevel,@JsonKey(name: 'unit_of_measure') String unitOfMeasure,@JsonKey(name: 'storage_location') String? storageLocation,@JsonKey(name: 'unit_cost') double unitCost,@JsonKey(name: 'supplier_name') String? supplierName,@JsonKey(name: 'supplier_contact') String? supplierContact,@JsonKey(name: 'compatible_machine_ids') List<String> compatibleMachineIds, String? specification, String? notes,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'is_low_stock') bool isLowStock,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'updated_at') String? updatedAt
});




}
/// @nodoc
class _$SparePartModelCopyWithImpl<$Res>
    implements $SparePartModelCopyWith<$Res> {
  _$SparePartModelCopyWithImpl(this._self, this._then);

  final SparePartModel _self;
  final $Res Function(SparePartModel) _then;

/// Create a copy of SparePartModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? partNumber = null,Object? name = null,Object? category = freezed,Object? quantityInStock = null,Object? minStockLevel = null,Object? unitOfMeasure = null,Object? storageLocation = freezed,Object? unitCost = null,Object? supplierName = freezed,Object? supplierContact = freezed,Object? compatibleMachineIds = null,Object? specification = freezed,Object? notes = freezed,Object? imageUrl = freezed,Object? isLowStock = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,partNumber: null == partNumber ? _self.partNumber : partNumber // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,quantityInStock: null == quantityInStock ? _self.quantityInStock : quantityInStock // ignore: cast_nullable_to_non_nullable
as int,minStockLevel: null == minStockLevel ? _self.minStockLevel : minStockLevel // ignore: cast_nullable_to_non_nullable
as int,unitOfMeasure: null == unitOfMeasure ? _self.unitOfMeasure : unitOfMeasure // ignore: cast_nullable_to_non_nullable
as String,storageLocation: freezed == storageLocation ? _self.storageLocation : storageLocation // ignore: cast_nullable_to_non_nullable
as String?,unitCost: null == unitCost ? _self.unitCost : unitCost // ignore: cast_nullable_to_non_nullable
as double,supplierName: freezed == supplierName ? _self.supplierName : supplierName // ignore: cast_nullable_to_non_nullable
as String?,supplierContact: freezed == supplierContact ? _self.supplierContact : supplierContact // ignore: cast_nullable_to_non_nullable
as String?,compatibleMachineIds: null == compatibleMachineIds ? _self.compatibleMachineIds : compatibleMachineIds // ignore: cast_nullable_to_non_nullable
as List<String>,specification: freezed == specification ? _self.specification : specification // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,isLowStock: null == isLowStock ? _self.isLowStock : isLowStock // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [SparePartModel].
extension SparePartModelPatterns on SparePartModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SparePartModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SparePartModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SparePartModel value)  $default,){
final _that = this;
switch (_that) {
case _SparePartModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SparePartModel value)?  $default,){
final _that = this;
switch (_that) {
case _SparePartModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'part_number')  String partNumber,  String name,  String? category, @JsonKey(name: 'quantity_in_stock')  int quantityInStock, @JsonKey(name: 'min_stock_level')  int minStockLevel, @JsonKey(name: 'unit_of_measure')  String unitOfMeasure, @JsonKey(name: 'storage_location')  String? storageLocation, @JsonKey(name: 'unit_cost')  double unitCost, @JsonKey(name: 'supplier_name')  String? supplierName, @JsonKey(name: 'supplier_contact')  String? supplierContact, @JsonKey(name: 'compatible_machine_ids')  List<String> compatibleMachineIds,  String? specification,  String? notes, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'is_low_stock')  bool isLowStock, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SparePartModel() when $default != null:
return $default(_that.id,_that.partNumber,_that.name,_that.category,_that.quantityInStock,_that.minStockLevel,_that.unitOfMeasure,_that.storageLocation,_that.unitCost,_that.supplierName,_that.supplierContact,_that.compatibleMachineIds,_that.specification,_that.notes,_that.imageUrl,_that.isLowStock,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'part_number')  String partNumber,  String name,  String? category, @JsonKey(name: 'quantity_in_stock')  int quantityInStock, @JsonKey(name: 'min_stock_level')  int minStockLevel, @JsonKey(name: 'unit_of_measure')  String unitOfMeasure, @JsonKey(name: 'storage_location')  String? storageLocation, @JsonKey(name: 'unit_cost')  double unitCost, @JsonKey(name: 'supplier_name')  String? supplierName, @JsonKey(name: 'supplier_contact')  String? supplierContact, @JsonKey(name: 'compatible_machine_ids')  List<String> compatibleMachineIds,  String? specification,  String? notes, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'is_low_stock')  bool isLowStock, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _SparePartModel():
return $default(_that.id,_that.partNumber,_that.name,_that.category,_that.quantityInStock,_that.minStockLevel,_that.unitOfMeasure,_that.storageLocation,_that.unitCost,_that.supplierName,_that.supplierContact,_that.compatibleMachineIds,_that.specification,_that.notes,_that.imageUrl,_that.isLowStock,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'part_number')  String partNumber,  String name,  String? category, @JsonKey(name: 'quantity_in_stock')  int quantityInStock, @JsonKey(name: 'min_stock_level')  int minStockLevel, @JsonKey(name: 'unit_of_measure')  String unitOfMeasure, @JsonKey(name: 'storage_location')  String? storageLocation, @JsonKey(name: 'unit_cost')  double unitCost, @JsonKey(name: 'supplier_name')  String? supplierName, @JsonKey(name: 'supplier_contact')  String? supplierContact, @JsonKey(name: 'compatible_machine_ids')  List<String> compatibleMachineIds,  String? specification,  String? notes, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'is_low_stock')  bool isLowStock, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _SparePartModel() when $default != null:
return $default(_that.id,_that.partNumber,_that.name,_that.category,_that.quantityInStock,_that.minStockLevel,_that.unitOfMeasure,_that.storageLocation,_that.unitCost,_that.supplierName,_that.supplierContact,_that.compatibleMachineIds,_that.specification,_that.notes,_that.imageUrl,_that.isLowStock,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SparePartModel implements SparePartModel {
  const _SparePartModel({required this.id, @JsonKey(name: 'part_number') required this.partNumber, required this.name, this.category, @JsonKey(name: 'quantity_in_stock') this.quantityInStock = 0, @JsonKey(name: 'min_stock_level') this.minStockLevel = 1, @JsonKey(name: 'unit_of_measure') this.unitOfMeasure = 'Pcs', @JsonKey(name: 'storage_location') this.storageLocation, @JsonKey(name: 'unit_cost') this.unitCost = 0.0, @JsonKey(name: 'supplier_name') this.supplierName, @JsonKey(name: 'supplier_contact') this.supplierContact, @JsonKey(name: 'compatible_machine_ids') final  List<String> compatibleMachineIds = const [], this.specification, this.notes, @JsonKey(name: 'image_url') this.imageUrl, @JsonKey(name: 'is_low_stock') this.isLowStock = false, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt}): _compatibleMachineIds = compatibleMachineIds;
  factory _SparePartModel.fromJson(Map<String, dynamic> json) => _$SparePartModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'part_number') final  String partNumber;
@override final  String name;
@override final  String? category;
@override@JsonKey(name: 'quantity_in_stock') final  int quantityInStock;
@override@JsonKey(name: 'min_stock_level') final  int minStockLevel;
@override@JsonKey(name: 'unit_of_measure') final  String unitOfMeasure;
@override@JsonKey(name: 'storage_location') final  String? storageLocation;
@override@JsonKey(name: 'unit_cost') final  double unitCost;
@override@JsonKey(name: 'supplier_name') final  String? supplierName;
@override@JsonKey(name: 'supplier_contact') final  String? supplierContact;
 final  List<String> _compatibleMachineIds;
@override@JsonKey(name: 'compatible_machine_ids') List<String> get compatibleMachineIds {
  if (_compatibleMachineIds is EqualUnmodifiableListView) return _compatibleMachineIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_compatibleMachineIds);
}

@override final  String? specification;
@override final  String? notes;
@override@JsonKey(name: 'image_url') final  String? imageUrl;
@override@JsonKey(name: 'is_low_stock') final  bool isLowStock;
@override@JsonKey(name: 'created_at') final  String? createdAt;
@override@JsonKey(name: 'updated_at') final  String? updatedAt;

/// Create a copy of SparePartModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SparePartModelCopyWith<_SparePartModel> get copyWith => __$SparePartModelCopyWithImpl<_SparePartModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SparePartModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SparePartModel&&(identical(other.id, id) || other.id == id)&&(identical(other.partNumber, partNumber) || other.partNumber == partNumber)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.quantityInStock, quantityInStock) || other.quantityInStock == quantityInStock)&&(identical(other.minStockLevel, minStockLevel) || other.minStockLevel == minStockLevel)&&(identical(other.unitOfMeasure, unitOfMeasure) || other.unitOfMeasure == unitOfMeasure)&&(identical(other.storageLocation, storageLocation) || other.storageLocation == storageLocation)&&(identical(other.unitCost, unitCost) || other.unitCost == unitCost)&&(identical(other.supplierName, supplierName) || other.supplierName == supplierName)&&(identical(other.supplierContact, supplierContact) || other.supplierContact == supplierContact)&&const DeepCollectionEquality().equals(other._compatibleMachineIds, _compatibleMachineIds)&&(identical(other.specification, specification) || other.specification == specification)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.isLowStock, isLowStock) || other.isLowStock == isLowStock)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,partNumber,name,category,quantityInStock,minStockLevel,unitOfMeasure,storageLocation,unitCost,supplierName,supplierContact,const DeepCollectionEquality().hash(_compatibleMachineIds),specification,notes,imageUrl,isLowStock,createdAt,updatedAt);

@override
String toString() {
  return 'SparePartModel(id: $id, partNumber: $partNumber, name: $name, category: $category, quantityInStock: $quantityInStock, minStockLevel: $minStockLevel, unitOfMeasure: $unitOfMeasure, storageLocation: $storageLocation, unitCost: $unitCost, supplierName: $supplierName, supplierContact: $supplierContact, compatibleMachineIds: $compatibleMachineIds, specification: $specification, notes: $notes, imageUrl: $imageUrl, isLowStock: $isLowStock, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$SparePartModelCopyWith<$Res> implements $SparePartModelCopyWith<$Res> {
  factory _$SparePartModelCopyWith(_SparePartModel value, $Res Function(_SparePartModel) _then) = __$SparePartModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'part_number') String partNumber, String name, String? category,@JsonKey(name: 'quantity_in_stock') int quantityInStock,@JsonKey(name: 'min_stock_level') int minStockLevel,@JsonKey(name: 'unit_of_measure') String unitOfMeasure,@JsonKey(name: 'storage_location') String? storageLocation,@JsonKey(name: 'unit_cost') double unitCost,@JsonKey(name: 'supplier_name') String? supplierName,@JsonKey(name: 'supplier_contact') String? supplierContact,@JsonKey(name: 'compatible_machine_ids') List<String> compatibleMachineIds, String? specification, String? notes,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'is_low_stock') bool isLowStock,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'updated_at') String? updatedAt
});




}
/// @nodoc
class __$SparePartModelCopyWithImpl<$Res>
    implements _$SparePartModelCopyWith<$Res> {
  __$SparePartModelCopyWithImpl(this._self, this._then);

  final _SparePartModel _self;
  final $Res Function(_SparePartModel) _then;

/// Create a copy of SparePartModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? partNumber = null,Object? name = null,Object? category = freezed,Object? quantityInStock = null,Object? minStockLevel = null,Object? unitOfMeasure = null,Object? storageLocation = freezed,Object? unitCost = null,Object? supplierName = freezed,Object? supplierContact = freezed,Object? compatibleMachineIds = null,Object? specification = freezed,Object? notes = freezed,Object? imageUrl = freezed,Object? isLowStock = null,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_SparePartModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,partNumber: null == partNumber ? _self.partNumber : partNumber // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,quantityInStock: null == quantityInStock ? _self.quantityInStock : quantityInStock // ignore: cast_nullable_to_non_nullable
as int,minStockLevel: null == minStockLevel ? _self.minStockLevel : minStockLevel // ignore: cast_nullable_to_non_nullable
as int,unitOfMeasure: null == unitOfMeasure ? _self.unitOfMeasure : unitOfMeasure // ignore: cast_nullable_to_non_nullable
as String,storageLocation: freezed == storageLocation ? _self.storageLocation : storageLocation // ignore: cast_nullable_to_non_nullable
as String?,unitCost: null == unitCost ? _self.unitCost : unitCost // ignore: cast_nullable_to_non_nullable
as double,supplierName: freezed == supplierName ? _self.supplierName : supplierName // ignore: cast_nullable_to_non_nullable
as String?,supplierContact: freezed == supplierContact ? _self.supplierContact : supplierContact // ignore: cast_nullable_to_non_nullable
as String?,compatibleMachineIds: null == compatibleMachineIds ? _self._compatibleMachineIds : compatibleMachineIds // ignore: cast_nullable_to_non_nullable
as List<String>,specification: freezed == specification ? _self.specification : specification // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,isLowStock: null == isLowStock ? _self.isLowStock : isLowStock // ignore: cast_nullable_to_non_nullable
as bool,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$SparePartListResponse {

 int get count;@JsonKey(name: 'low_stock_count') int get lowStockCount;@JsonKey(name: 'spare_parts') List<SparePartModel> get spareParts;
/// Create a copy of SparePartListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SparePartListResponseCopyWith<SparePartListResponse> get copyWith => _$SparePartListResponseCopyWithImpl<SparePartListResponse>(this as SparePartListResponse, _$identity);

  /// Serializes this SparePartListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SparePartListResponse&&(identical(other.count, count) || other.count == count)&&(identical(other.lowStockCount, lowStockCount) || other.lowStockCount == lowStockCount)&&const DeepCollectionEquality().equals(other.spareParts, spareParts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,count,lowStockCount,const DeepCollectionEquality().hash(spareParts));

@override
String toString() {
  return 'SparePartListResponse(count: $count, lowStockCount: $lowStockCount, spareParts: $spareParts)';
}


}

/// @nodoc
abstract mixin class $SparePartListResponseCopyWith<$Res>  {
  factory $SparePartListResponseCopyWith(SparePartListResponse value, $Res Function(SparePartListResponse) _then) = _$SparePartListResponseCopyWithImpl;
@useResult
$Res call({
 int count,@JsonKey(name: 'low_stock_count') int lowStockCount,@JsonKey(name: 'spare_parts') List<SparePartModel> spareParts
});




}
/// @nodoc
class _$SparePartListResponseCopyWithImpl<$Res>
    implements $SparePartListResponseCopyWith<$Res> {
  _$SparePartListResponseCopyWithImpl(this._self, this._then);

  final SparePartListResponse _self;
  final $Res Function(SparePartListResponse) _then;

/// Create a copy of SparePartListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? lowStockCount = null,Object? spareParts = null,}) {
  return _then(_self.copyWith(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,lowStockCount: null == lowStockCount ? _self.lowStockCount : lowStockCount // ignore: cast_nullable_to_non_nullable
as int,spareParts: null == spareParts ? _self.spareParts : spareParts // ignore: cast_nullable_to_non_nullable
as List<SparePartModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [SparePartListResponse].
extension SparePartListResponsePatterns on SparePartListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SparePartListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SparePartListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SparePartListResponse value)  $default,){
final _that = this;
switch (_that) {
case _SparePartListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SparePartListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _SparePartListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count, @JsonKey(name: 'low_stock_count')  int lowStockCount, @JsonKey(name: 'spare_parts')  List<SparePartModel> spareParts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SparePartListResponse() when $default != null:
return $default(_that.count,_that.lowStockCount,_that.spareParts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count, @JsonKey(name: 'low_stock_count')  int lowStockCount, @JsonKey(name: 'spare_parts')  List<SparePartModel> spareParts)  $default,) {final _that = this;
switch (_that) {
case _SparePartListResponse():
return $default(_that.count,_that.lowStockCount,_that.spareParts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count, @JsonKey(name: 'low_stock_count')  int lowStockCount, @JsonKey(name: 'spare_parts')  List<SparePartModel> spareParts)?  $default,) {final _that = this;
switch (_that) {
case _SparePartListResponse() when $default != null:
return $default(_that.count,_that.lowStockCount,_that.spareParts);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SparePartListResponse implements SparePartListResponse {
  const _SparePartListResponse({required this.count, @JsonKey(name: 'low_stock_count') this.lowStockCount = 0, @JsonKey(name: 'spare_parts') required final  List<SparePartModel> spareParts}): _spareParts = spareParts;
  factory _SparePartListResponse.fromJson(Map<String, dynamic> json) => _$SparePartListResponseFromJson(json);

@override final  int count;
@override@JsonKey(name: 'low_stock_count') final  int lowStockCount;
 final  List<SparePartModel> _spareParts;
@override@JsonKey(name: 'spare_parts') List<SparePartModel> get spareParts {
  if (_spareParts is EqualUnmodifiableListView) return _spareParts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_spareParts);
}


/// Create a copy of SparePartListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SparePartListResponseCopyWith<_SparePartListResponse> get copyWith => __$SparePartListResponseCopyWithImpl<_SparePartListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SparePartListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SparePartListResponse&&(identical(other.count, count) || other.count == count)&&(identical(other.lowStockCount, lowStockCount) || other.lowStockCount == lowStockCount)&&const DeepCollectionEquality().equals(other._spareParts, _spareParts));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,count,lowStockCount,const DeepCollectionEquality().hash(_spareParts));

@override
String toString() {
  return 'SparePartListResponse(count: $count, lowStockCount: $lowStockCount, spareParts: $spareParts)';
}


}

/// @nodoc
abstract mixin class _$SparePartListResponseCopyWith<$Res> implements $SparePartListResponseCopyWith<$Res> {
  factory _$SparePartListResponseCopyWith(_SparePartListResponse value, $Res Function(_SparePartListResponse) _then) = __$SparePartListResponseCopyWithImpl;
@override @useResult
$Res call({
 int count,@JsonKey(name: 'low_stock_count') int lowStockCount,@JsonKey(name: 'spare_parts') List<SparePartModel> spareParts
});




}
/// @nodoc
class __$SparePartListResponseCopyWithImpl<$Res>
    implements _$SparePartListResponseCopyWith<$Res> {
  __$SparePartListResponseCopyWithImpl(this._self, this._then);

  final _SparePartListResponse _self;
  final $Res Function(_SparePartListResponse) _then;

/// Create a copy of SparePartListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? lowStockCount = null,Object? spareParts = null,}) {
  return _then(_SparePartListResponse(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,lowStockCount: null == lowStockCount ? _self.lowStockCount : lowStockCount // ignore: cast_nullable_to_non_nullable
as int,spareParts: null == spareParts ? _self._spareParts : spareParts // ignore: cast_nullable_to_non_nullable
as List<SparePartModel>,
  ));
}


}

// dart format on
