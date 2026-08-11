// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'machine_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MachineModel {

 String get id; String get name;@JsonKey(name: 'machine_id') String get machineId;@JsonKey(name: 'machine_type') String get machineType; String? get manufacturer; String? get model;@JsonKey(name: 'serial_number') String? get serialNumber;@JsonKey(name: 'installation_date') String? get installationDate; String? get plant; String? get department; String? get location; String? get capacity;@JsonKey(name: 'operating_hours') int get operatingHours;@JsonKey(name: 'maintenance_frequency') String? get maintenanceFrequency;@JsonKey(name: 'last_maintenance_date') String? get lastMaintenanceDate;@JsonKey(name: 'next_maintenance_date') String? get nextMaintenanceDate;@JsonKey(name: 'current_status') MachineStatus get currentStatus; String? get description; String? get notes;@JsonKey(name: 'image_url') String? get imageUrl;@JsonKey(name: 'custom_specs') Map<String, dynamic> get customSpecs;@JsonKey(name: 'linked_documents_count') int get linkedDocumentsCount;@JsonKey(name: 'maintenance_count') int get maintenanceCount;@JsonKey(name: 'qr_payload') String? get qrPayload;@JsonKey(name: 'created_at') String? get createdAt;@JsonKey(name: 'updated_at') String? get updatedAt;
/// Create a copy of MachineModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MachineModelCopyWith<MachineModel> get copyWith => _$MachineModelCopyWithImpl<MachineModel>(this as MachineModel, _$identity);

  /// Serializes this MachineModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MachineModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.machineId, machineId) || other.machineId == machineId)&&(identical(other.machineType, machineType) || other.machineType == machineType)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.model, model) || other.model == model)&&(identical(other.serialNumber, serialNumber) || other.serialNumber == serialNumber)&&(identical(other.installationDate, installationDate) || other.installationDate == installationDate)&&(identical(other.plant, plant) || other.plant == plant)&&(identical(other.department, department) || other.department == department)&&(identical(other.location, location) || other.location == location)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.operatingHours, operatingHours) || other.operatingHours == operatingHours)&&(identical(other.maintenanceFrequency, maintenanceFrequency) || other.maintenanceFrequency == maintenanceFrequency)&&(identical(other.lastMaintenanceDate, lastMaintenanceDate) || other.lastMaintenanceDate == lastMaintenanceDate)&&(identical(other.nextMaintenanceDate, nextMaintenanceDate) || other.nextMaintenanceDate == nextMaintenanceDate)&&(identical(other.currentStatus, currentStatus) || other.currentStatus == currentStatus)&&(identical(other.description, description) || other.description == description)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&const DeepCollectionEquality().equals(other.customSpecs, customSpecs)&&(identical(other.linkedDocumentsCount, linkedDocumentsCount) || other.linkedDocumentsCount == linkedDocumentsCount)&&(identical(other.maintenanceCount, maintenanceCount) || other.maintenanceCount == maintenanceCount)&&(identical(other.qrPayload, qrPayload) || other.qrPayload == qrPayload)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,machineId,machineType,manufacturer,model,serialNumber,installationDate,plant,department,location,capacity,operatingHours,maintenanceFrequency,lastMaintenanceDate,nextMaintenanceDate,currentStatus,description,notes,imageUrl,const DeepCollectionEquality().hash(customSpecs),linkedDocumentsCount,maintenanceCount,qrPayload,createdAt,updatedAt]);

@override
String toString() {
  return 'MachineModel(id: $id, name: $name, machineId: $machineId, machineType: $machineType, manufacturer: $manufacturer, model: $model, serialNumber: $serialNumber, installationDate: $installationDate, plant: $plant, department: $department, location: $location, capacity: $capacity, operatingHours: $operatingHours, maintenanceFrequency: $maintenanceFrequency, lastMaintenanceDate: $lastMaintenanceDate, nextMaintenanceDate: $nextMaintenanceDate, currentStatus: $currentStatus, description: $description, notes: $notes, imageUrl: $imageUrl, customSpecs: $customSpecs, linkedDocumentsCount: $linkedDocumentsCount, maintenanceCount: $maintenanceCount, qrPayload: $qrPayload, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $MachineModelCopyWith<$Res>  {
  factory $MachineModelCopyWith(MachineModel value, $Res Function(MachineModel) _then) = _$MachineModelCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(name: 'machine_id') String machineId,@JsonKey(name: 'machine_type') String machineType, String? manufacturer, String? model,@JsonKey(name: 'serial_number') String? serialNumber,@JsonKey(name: 'installation_date') String? installationDate, String? plant, String? department, String? location, String? capacity,@JsonKey(name: 'operating_hours') int operatingHours,@JsonKey(name: 'maintenance_frequency') String? maintenanceFrequency,@JsonKey(name: 'last_maintenance_date') String? lastMaintenanceDate,@JsonKey(name: 'next_maintenance_date') String? nextMaintenanceDate,@JsonKey(name: 'current_status') MachineStatus currentStatus, String? description, String? notes,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'custom_specs') Map<String, dynamic> customSpecs,@JsonKey(name: 'linked_documents_count') int linkedDocumentsCount,@JsonKey(name: 'maintenance_count') int maintenanceCount,@JsonKey(name: 'qr_payload') String? qrPayload,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'updated_at') String? updatedAt
});




}
/// @nodoc
class _$MachineModelCopyWithImpl<$Res>
    implements $MachineModelCopyWith<$Res> {
  _$MachineModelCopyWithImpl(this._self, this._then);

  final MachineModel _self;
  final $Res Function(MachineModel) _then;

/// Create a copy of MachineModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? machineId = null,Object? machineType = null,Object? manufacturer = freezed,Object? model = freezed,Object? serialNumber = freezed,Object? installationDate = freezed,Object? plant = freezed,Object? department = freezed,Object? location = freezed,Object? capacity = freezed,Object? operatingHours = null,Object? maintenanceFrequency = freezed,Object? lastMaintenanceDate = freezed,Object? nextMaintenanceDate = freezed,Object? currentStatus = null,Object? description = freezed,Object? notes = freezed,Object? imageUrl = freezed,Object? customSpecs = null,Object? linkedDocumentsCount = null,Object? maintenanceCount = null,Object? qrPayload = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,machineId: null == machineId ? _self.machineId : machineId // ignore: cast_nullable_to_non_nullable
as String,machineType: null == machineType ? _self.machineType : machineType // ignore: cast_nullable_to_non_nullable
as String,manufacturer: freezed == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,serialNumber: freezed == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String?,installationDate: freezed == installationDate ? _self.installationDate : installationDate // ignore: cast_nullable_to_non_nullable
as String?,plant: freezed == plant ? _self.plant : plant // ignore: cast_nullable_to_non_nullable
as String?,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as String?,operatingHours: null == operatingHours ? _self.operatingHours : operatingHours // ignore: cast_nullable_to_non_nullable
as int,maintenanceFrequency: freezed == maintenanceFrequency ? _self.maintenanceFrequency : maintenanceFrequency // ignore: cast_nullable_to_non_nullable
as String?,lastMaintenanceDate: freezed == lastMaintenanceDate ? _self.lastMaintenanceDate : lastMaintenanceDate // ignore: cast_nullable_to_non_nullable
as String?,nextMaintenanceDate: freezed == nextMaintenanceDate ? _self.nextMaintenanceDate : nextMaintenanceDate // ignore: cast_nullable_to_non_nullable
as String?,currentStatus: null == currentStatus ? _self.currentStatus : currentStatus // ignore: cast_nullable_to_non_nullable
as MachineStatus,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,customSpecs: null == customSpecs ? _self.customSpecs : customSpecs // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,linkedDocumentsCount: null == linkedDocumentsCount ? _self.linkedDocumentsCount : linkedDocumentsCount // ignore: cast_nullable_to_non_nullable
as int,maintenanceCount: null == maintenanceCount ? _self.maintenanceCount : maintenanceCount // ignore: cast_nullable_to_non_nullable
as int,qrPayload: freezed == qrPayload ? _self.qrPayload : qrPayload // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MachineModel].
extension MachineModelPatterns on MachineModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MachineModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MachineModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MachineModel value)  $default,){
final _that = this;
switch (_that) {
case _MachineModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MachineModel value)?  $default,){
final _that = this;
switch (_that) {
case _MachineModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'machine_id')  String machineId, @JsonKey(name: 'machine_type')  String machineType,  String? manufacturer,  String? model, @JsonKey(name: 'serial_number')  String? serialNumber, @JsonKey(name: 'installation_date')  String? installationDate,  String? plant,  String? department,  String? location,  String? capacity, @JsonKey(name: 'operating_hours')  int operatingHours, @JsonKey(name: 'maintenance_frequency')  String? maintenanceFrequency, @JsonKey(name: 'last_maintenance_date')  String? lastMaintenanceDate, @JsonKey(name: 'next_maintenance_date')  String? nextMaintenanceDate, @JsonKey(name: 'current_status')  MachineStatus currentStatus,  String? description,  String? notes, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'custom_specs')  Map<String, dynamic> customSpecs, @JsonKey(name: 'linked_documents_count')  int linkedDocumentsCount, @JsonKey(name: 'maintenance_count')  int maintenanceCount, @JsonKey(name: 'qr_payload')  String? qrPayload, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MachineModel() when $default != null:
return $default(_that.id,_that.name,_that.machineId,_that.machineType,_that.manufacturer,_that.model,_that.serialNumber,_that.installationDate,_that.plant,_that.department,_that.location,_that.capacity,_that.operatingHours,_that.maintenanceFrequency,_that.lastMaintenanceDate,_that.nextMaintenanceDate,_that.currentStatus,_that.description,_that.notes,_that.imageUrl,_that.customSpecs,_that.linkedDocumentsCount,_that.maintenanceCount,_that.qrPayload,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'machine_id')  String machineId, @JsonKey(name: 'machine_type')  String machineType,  String? manufacturer,  String? model, @JsonKey(name: 'serial_number')  String? serialNumber, @JsonKey(name: 'installation_date')  String? installationDate,  String? plant,  String? department,  String? location,  String? capacity, @JsonKey(name: 'operating_hours')  int operatingHours, @JsonKey(name: 'maintenance_frequency')  String? maintenanceFrequency, @JsonKey(name: 'last_maintenance_date')  String? lastMaintenanceDate, @JsonKey(name: 'next_maintenance_date')  String? nextMaintenanceDate, @JsonKey(name: 'current_status')  MachineStatus currentStatus,  String? description,  String? notes, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'custom_specs')  Map<String, dynamic> customSpecs, @JsonKey(name: 'linked_documents_count')  int linkedDocumentsCount, @JsonKey(name: 'maintenance_count')  int maintenanceCount, @JsonKey(name: 'qr_payload')  String? qrPayload, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MachineModel():
return $default(_that.id,_that.name,_that.machineId,_that.machineType,_that.manufacturer,_that.model,_that.serialNumber,_that.installationDate,_that.plant,_that.department,_that.location,_that.capacity,_that.operatingHours,_that.maintenanceFrequency,_that.lastMaintenanceDate,_that.nextMaintenanceDate,_that.currentStatus,_that.description,_that.notes,_that.imageUrl,_that.customSpecs,_that.linkedDocumentsCount,_that.maintenanceCount,_that.qrPayload,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(name: 'machine_id')  String machineId, @JsonKey(name: 'machine_type')  String machineType,  String? manufacturer,  String? model, @JsonKey(name: 'serial_number')  String? serialNumber, @JsonKey(name: 'installation_date')  String? installationDate,  String? plant,  String? department,  String? location,  String? capacity, @JsonKey(name: 'operating_hours')  int operatingHours, @JsonKey(name: 'maintenance_frequency')  String? maintenanceFrequency, @JsonKey(name: 'last_maintenance_date')  String? lastMaintenanceDate, @JsonKey(name: 'next_maintenance_date')  String? nextMaintenanceDate, @JsonKey(name: 'current_status')  MachineStatus currentStatus,  String? description,  String? notes, @JsonKey(name: 'image_url')  String? imageUrl, @JsonKey(name: 'custom_specs')  Map<String, dynamic> customSpecs, @JsonKey(name: 'linked_documents_count')  int linkedDocumentsCount, @JsonKey(name: 'maintenance_count')  int maintenanceCount, @JsonKey(name: 'qr_payload')  String? qrPayload, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MachineModel() when $default != null:
return $default(_that.id,_that.name,_that.machineId,_that.machineType,_that.manufacturer,_that.model,_that.serialNumber,_that.installationDate,_that.plant,_that.department,_that.location,_that.capacity,_that.operatingHours,_that.maintenanceFrequency,_that.lastMaintenanceDate,_that.nextMaintenanceDate,_that.currentStatus,_that.description,_that.notes,_that.imageUrl,_that.customSpecs,_that.linkedDocumentsCount,_that.maintenanceCount,_that.qrPayload,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MachineModel implements MachineModel {
  const _MachineModel({required this.id, required this.name, @JsonKey(name: 'machine_id') required this.machineId, @JsonKey(name: 'machine_type') required this.machineType, this.manufacturer, this.model, @JsonKey(name: 'serial_number') this.serialNumber, @JsonKey(name: 'installation_date') this.installationDate, this.plant, this.department, this.location, this.capacity, @JsonKey(name: 'operating_hours') this.operatingHours = 0, @JsonKey(name: 'maintenance_frequency') this.maintenanceFrequency, @JsonKey(name: 'last_maintenance_date') this.lastMaintenanceDate, @JsonKey(name: 'next_maintenance_date') this.nextMaintenanceDate, @JsonKey(name: 'current_status') this.currentStatus = MachineStatus.operational, this.description, this.notes, @JsonKey(name: 'image_url') this.imageUrl, @JsonKey(name: 'custom_specs') final  Map<String, dynamic> customSpecs = const {}, @JsonKey(name: 'linked_documents_count') this.linkedDocumentsCount = 0, @JsonKey(name: 'maintenance_count') this.maintenanceCount = 0, @JsonKey(name: 'qr_payload') this.qrPayload, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt}): _customSpecs = customSpecs;
  factory _MachineModel.fromJson(Map<String, dynamic> json) => _$MachineModelFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(name: 'machine_id') final  String machineId;
@override@JsonKey(name: 'machine_type') final  String machineType;
@override final  String? manufacturer;
@override final  String? model;
@override@JsonKey(name: 'serial_number') final  String? serialNumber;
@override@JsonKey(name: 'installation_date') final  String? installationDate;
@override final  String? plant;
@override final  String? department;
@override final  String? location;
@override final  String? capacity;
@override@JsonKey(name: 'operating_hours') final  int operatingHours;
@override@JsonKey(name: 'maintenance_frequency') final  String? maintenanceFrequency;
@override@JsonKey(name: 'last_maintenance_date') final  String? lastMaintenanceDate;
@override@JsonKey(name: 'next_maintenance_date') final  String? nextMaintenanceDate;
@override@JsonKey(name: 'current_status') final  MachineStatus currentStatus;
@override final  String? description;
@override final  String? notes;
@override@JsonKey(name: 'image_url') final  String? imageUrl;
 final  Map<String, dynamic> _customSpecs;
@override@JsonKey(name: 'custom_specs') Map<String, dynamic> get customSpecs {
  if (_customSpecs is EqualUnmodifiableMapView) return _customSpecs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_customSpecs);
}

@override@JsonKey(name: 'linked_documents_count') final  int linkedDocumentsCount;
@override@JsonKey(name: 'maintenance_count') final  int maintenanceCount;
@override@JsonKey(name: 'qr_payload') final  String? qrPayload;
@override@JsonKey(name: 'created_at') final  String? createdAt;
@override@JsonKey(name: 'updated_at') final  String? updatedAt;

/// Create a copy of MachineModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MachineModelCopyWith<_MachineModel> get copyWith => __$MachineModelCopyWithImpl<_MachineModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MachineModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MachineModel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.machineId, machineId) || other.machineId == machineId)&&(identical(other.machineType, machineType) || other.machineType == machineType)&&(identical(other.manufacturer, manufacturer) || other.manufacturer == manufacturer)&&(identical(other.model, model) || other.model == model)&&(identical(other.serialNumber, serialNumber) || other.serialNumber == serialNumber)&&(identical(other.installationDate, installationDate) || other.installationDate == installationDate)&&(identical(other.plant, plant) || other.plant == plant)&&(identical(other.department, department) || other.department == department)&&(identical(other.location, location) || other.location == location)&&(identical(other.capacity, capacity) || other.capacity == capacity)&&(identical(other.operatingHours, operatingHours) || other.operatingHours == operatingHours)&&(identical(other.maintenanceFrequency, maintenanceFrequency) || other.maintenanceFrequency == maintenanceFrequency)&&(identical(other.lastMaintenanceDate, lastMaintenanceDate) || other.lastMaintenanceDate == lastMaintenanceDate)&&(identical(other.nextMaintenanceDate, nextMaintenanceDate) || other.nextMaintenanceDate == nextMaintenanceDate)&&(identical(other.currentStatus, currentStatus) || other.currentStatus == currentStatus)&&(identical(other.description, description) || other.description == description)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&const DeepCollectionEquality().equals(other._customSpecs, _customSpecs)&&(identical(other.linkedDocumentsCount, linkedDocumentsCount) || other.linkedDocumentsCount == linkedDocumentsCount)&&(identical(other.maintenanceCount, maintenanceCount) || other.maintenanceCount == maintenanceCount)&&(identical(other.qrPayload, qrPayload) || other.qrPayload == qrPayload)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hashAll([runtimeType,id,name,machineId,machineType,manufacturer,model,serialNumber,installationDate,plant,department,location,capacity,operatingHours,maintenanceFrequency,lastMaintenanceDate,nextMaintenanceDate,currentStatus,description,notes,imageUrl,const DeepCollectionEquality().hash(_customSpecs),linkedDocumentsCount,maintenanceCount,qrPayload,createdAt,updatedAt]);

@override
String toString() {
  return 'MachineModel(id: $id, name: $name, machineId: $machineId, machineType: $machineType, manufacturer: $manufacturer, model: $model, serialNumber: $serialNumber, installationDate: $installationDate, plant: $plant, department: $department, location: $location, capacity: $capacity, operatingHours: $operatingHours, maintenanceFrequency: $maintenanceFrequency, lastMaintenanceDate: $lastMaintenanceDate, nextMaintenanceDate: $nextMaintenanceDate, currentStatus: $currentStatus, description: $description, notes: $notes, imageUrl: $imageUrl, customSpecs: $customSpecs, linkedDocumentsCount: $linkedDocumentsCount, maintenanceCount: $maintenanceCount, qrPayload: $qrPayload, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MachineModelCopyWith<$Res> implements $MachineModelCopyWith<$Res> {
  factory _$MachineModelCopyWith(_MachineModel value, $Res Function(_MachineModel) _then) = __$MachineModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(name: 'machine_id') String machineId,@JsonKey(name: 'machine_type') String machineType, String? manufacturer, String? model,@JsonKey(name: 'serial_number') String? serialNumber,@JsonKey(name: 'installation_date') String? installationDate, String? plant, String? department, String? location, String? capacity,@JsonKey(name: 'operating_hours') int operatingHours,@JsonKey(name: 'maintenance_frequency') String? maintenanceFrequency,@JsonKey(name: 'last_maintenance_date') String? lastMaintenanceDate,@JsonKey(name: 'next_maintenance_date') String? nextMaintenanceDate,@JsonKey(name: 'current_status') MachineStatus currentStatus, String? description, String? notes,@JsonKey(name: 'image_url') String? imageUrl,@JsonKey(name: 'custom_specs') Map<String, dynamic> customSpecs,@JsonKey(name: 'linked_documents_count') int linkedDocumentsCount,@JsonKey(name: 'maintenance_count') int maintenanceCount,@JsonKey(name: 'qr_payload') String? qrPayload,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'updated_at') String? updatedAt
});




}
/// @nodoc
class __$MachineModelCopyWithImpl<$Res>
    implements _$MachineModelCopyWith<$Res> {
  __$MachineModelCopyWithImpl(this._self, this._then);

  final _MachineModel _self;
  final $Res Function(_MachineModel) _then;

/// Create a copy of MachineModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? machineId = null,Object? machineType = null,Object? manufacturer = freezed,Object? model = freezed,Object? serialNumber = freezed,Object? installationDate = freezed,Object? plant = freezed,Object? department = freezed,Object? location = freezed,Object? capacity = freezed,Object? operatingHours = null,Object? maintenanceFrequency = freezed,Object? lastMaintenanceDate = freezed,Object? nextMaintenanceDate = freezed,Object? currentStatus = null,Object? description = freezed,Object? notes = freezed,Object? imageUrl = freezed,Object? customSpecs = null,Object? linkedDocumentsCount = null,Object? maintenanceCount = null,Object? qrPayload = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_MachineModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,machineId: null == machineId ? _self.machineId : machineId // ignore: cast_nullable_to_non_nullable
as String,machineType: null == machineType ? _self.machineType : machineType // ignore: cast_nullable_to_non_nullable
as String,manufacturer: freezed == manufacturer ? _self.manufacturer : manufacturer // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,serialNumber: freezed == serialNumber ? _self.serialNumber : serialNumber // ignore: cast_nullable_to_non_nullable
as String?,installationDate: freezed == installationDate ? _self.installationDate : installationDate // ignore: cast_nullable_to_non_nullable
as String?,plant: freezed == plant ? _self.plant : plant // ignore: cast_nullable_to_non_nullable
as String?,department: freezed == department ? _self.department : department // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,capacity: freezed == capacity ? _self.capacity : capacity // ignore: cast_nullable_to_non_nullable
as String?,operatingHours: null == operatingHours ? _self.operatingHours : operatingHours // ignore: cast_nullable_to_non_nullable
as int,maintenanceFrequency: freezed == maintenanceFrequency ? _self.maintenanceFrequency : maintenanceFrequency // ignore: cast_nullable_to_non_nullable
as String?,lastMaintenanceDate: freezed == lastMaintenanceDate ? _self.lastMaintenanceDate : lastMaintenanceDate // ignore: cast_nullable_to_non_nullable
as String?,nextMaintenanceDate: freezed == nextMaintenanceDate ? _self.nextMaintenanceDate : nextMaintenanceDate // ignore: cast_nullable_to_non_nullable
as String?,currentStatus: null == currentStatus ? _self.currentStatus : currentStatus // ignore: cast_nullable_to_non_nullable
as MachineStatus,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,customSpecs: null == customSpecs ? _self._customSpecs : customSpecs // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,linkedDocumentsCount: null == linkedDocumentsCount ? _self.linkedDocumentsCount : linkedDocumentsCount // ignore: cast_nullable_to_non_nullable
as int,maintenanceCount: null == maintenanceCount ? _self.maintenanceCount : maintenanceCount // ignore: cast_nullable_to_non_nullable
as int,qrPayload: freezed == qrPayload ? _self.qrPayload : qrPayload // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MachineListResponse {

 int get count; List<MachineModel> get machines;
/// Create a copy of MachineListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MachineListResponseCopyWith<MachineListResponse> get copyWith => _$MachineListResponseCopyWithImpl<MachineListResponse>(this as MachineListResponse, _$identity);

  /// Serializes this MachineListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MachineListResponse&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.machines, machines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,count,const DeepCollectionEquality().hash(machines));

@override
String toString() {
  return 'MachineListResponse(count: $count, machines: $machines)';
}


}

/// @nodoc
abstract mixin class $MachineListResponseCopyWith<$Res>  {
  factory $MachineListResponseCopyWith(MachineListResponse value, $Res Function(MachineListResponse) _then) = _$MachineListResponseCopyWithImpl;
@useResult
$Res call({
 int count, List<MachineModel> machines
});




}
/// @nodoc
class _$MachineListResponseCopyWithImpl<$Res>
    implements $MachineListResponseCopyWith<$Res> {
  _$MachineListResponseCopyWithImpl(this._self, this._then);

  final MachineListResponse _self;
  final $Res Function(MachineListResponse) _then;

/// Create a copy of MachineListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? machines = null,}) {
  return _then(_self.copyWith(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,machines: null == machines ? _self.machines : machines // ignore: cast_nullable_to_non_nullable
as List<MachineModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [MachineListResponse].
extension MachineListResponsePatterns on MachineListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MachineListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MachineListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MachineListResponse value)  $default,){
final _that = this;
switch (_that) {
case _MachineListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MachineListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MachineListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  List<MachineModel> machines)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MachineListResponse() when $default != null:
return $default(_that.count,_that.machines);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  List<MachineModel> machines)  $default,) {final _that = this;
switch (_that) {
case _MachineListResponse():
return $default(_that.count,_that.machines);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  List<MachineModel> machines)?  $default,) {final _that = this;
switch (_that) {
case _MachineListResponse() when $default != null:
return $default(_that.count,_that.machines);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MachineListResponse implements MachineListResponse {
  const _MachineListResponse({required this.count, required final  List<MachineModel> machines}): _machines = machines;
  factory _MachineListResponse.fromJson(Map<String, dynamic> json) => _$MachineListResponseFromJson(json);

@override final  int count;
 final  List<MachineModel> _machines;
@override List<MachineModel> get machines {
  if (_machines is EqualUnmodifiableListView) return _machines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_machines);
}


/// Create a copy of MachineListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MachineListResponseCopyWith<_MachineListResponse> get copyWith => __$MachineListResponseCopyWithImpl<_MachineListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MachineListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MachineListResponse&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other._machines, _machines));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,count,const DeepCollectionEquality().hash(_machines));

@override
String toString() {
  return 'MachineListResponse(count: $count, machines: $machines)';
}


}

/// @nodoc
abstract mixin class _$MachineListResponseCopyWith<$Res> implements $MachineListResponseCopyWith<$Res> {
  factory _$MachineListResponseCopyWith(_MachineListResponse value, $Res Function(_MachineListResponse) _then) = __$MachineListResponseCopyWithImpl;
@override @useResult
$Res call({
 int count, List<MachineModel> machines
});




}
/// @nodoc
class __$MachineListResponseCopyWithImpl<$Res>
    implements _$MachineListResponseCopyWith<$Res> {
  __$MachineListResponseCopyWithImpl(this._self, this._then);

  final _MachineListResponse _self;
  final $Res Function(_MachineListResponse) _then;

/// Create a copy of MachineListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? machines = null,}) {
  return _then(_MachineListResponse(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,machines: null == machines ? _self._machines : machines // ignore: cast_nullable_to_non_nullable
as List<MachineModel>,
  ));
}


}

// dart format on
