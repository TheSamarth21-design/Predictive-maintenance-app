// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'maintenance_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MaintenanceRecordModel {

 String get id;@JsonKey(name: 'machine_id') String get machineId; String get title;@JsonKey(name: 'maintenance_type') String get maintenanceType; String? get description;@JsonKey(name: 'root_cause') String? get rootCause;@JsonKey(name: 'technician_name') String? get technicianName;@JsonKey(name: 'downtime_hours') double get downtimeHours; double get cost; String get status;@JsonKey(name: 'parts_replaced') List<dynamic> get partsReplaced; String? get notes;@JsonKey(name: 'performed_at') String? get performedAt;@JsonKey(name: 'created_at') String? get createdAt;@JsonKey(name: 'updated_at') String? get updatedAt;
/// Create a copy of MaintenanceRecordModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaintenanceRecordModelCopyWith<MaintenanceRecordModel> get copyWith => _$MaintenanceRecordModelCopyWithImpl<MaintenanceRecordModel>(this as MaintenanceRecordModel, _$identity);

  /// Serializes this MaintenanceRecordModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaintenanceRecordModel&&(identical(other.id, id) || other.id == id)&&(identical(other.machineId, machineId) || other.machineId == machineId)&&(identical(other.title, title) || other.title == title)&&(identical(other.maintenanceType, maintenanceType) || other.maintenanceType == maintenanceType)&&(identical(other.description, description) || other.description == description)&&(identical(other.rootCause, rootCause) || other.rootCause == rootCause)&&(identical(other.technicianName, technicianName) || other.technicianName == technicianName)&&(identical(other.downtimeHours, downtimeHours) || other.downtimeHours == downtimeHours)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other.partsReplaced, partsReplaced)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.performedAt, performedAt) || other.performedAt == performedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,machineId,title,maintenanceType,description,rootCause,technicianName,downtimeHours,cost,status,const DeepCollectionEquality().hash(partsReplaced),notes,performedAt,createdAt,updatedAt);

@override
String toString() {
  return 'MaintenanceRecordModel(id: $id, machineId: $machineId, title: $title, maintenanceType: $maintenanceType, description: $description, rootCause: $rootCause, technicianName: $technicianName, downtimeHours: $downtimeHours, cost: $cost, status: $status, partsReplaced: $partsReplaced, notes: $notes, performedAt: $performedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class $MaintenanceRecordModelCopyWith<$Res>  {
  factory $MaintenanceRecordModelCopyWith(MaintenanceRecordModel value, $Res Function(MaintenanceRecordModel) _then) = _$MaintenanceRecordModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'machine_id') String machineId, String title,@JsonKey(name: 'maintenance_type') String maintenanceType, String? description,@JsonKey(name: 'root_cause') String? rootCause,@JsonKey(name: 'technician_name') String? technicianName,@JsonKey(name: 'downtime_hours') double downtimeHours, double cost, String status,@JsonKey(name: 'parts_replaced') List<dynamic> partsReplaced, String? notes,@JsonKey(name: 'performed_at') String? performedAt,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'updated_at') String? updatedAt
});




}
/// @nodoc
class _$MaintenanceRecordModelCopyWithImpl<$Res>
    implements $MaintenanceRecordModelCopyWith<$Res> {
  _$MaintenanceRecordModelCopyWithImpl(this._self, this._then);

  final MaintenanceRecordModel _self;
  final $Res Function(MaintenanceRecordModel) _then;

/// Create a copy of MaintenanceRecordModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? machineId = null,Object? title = null,Object? maintenanceType = null,Object? description = freezed,Object? rootCause = freezed,Object? technicianName = freezed,Object? downtimeHours = null,Object? cost = null,Object? status = null,Object? partsReplaced = null,Object? notes = freezed,Object? performedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,machineId: null == machineId ? _self.machineId : machineId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,maintenanceType: null == maintenanceType ? _self.maintenanceType : maintenanceType // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,rootCause: freezed == rootCause ? _self.rootCause : rootCause // ignore: cast_nullable_to_non_nullable
as String?,technicianName: freezed == technicianName ? _self.technicianName : technicianName // ignore: cast_nullable_to_non_nullable
as String?,downtimeHours: null == downtimeHours ? _self.downtimeHours : downtimeHours // ignore: cast_nullable_to_non_nullable
as double,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,partsReplaced: null == partsReplaced ? _self.partsReplaced : partsReplaced // ignore: cast_nullable_to_non_nullable
as List<dynamic>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,performedAt: freezed == performedAt ? _self.performedAt : performedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [MaintenanceRecordModel].
extension MaintenanceRecordModelPatterns on MaintenanceRecordModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaintenanceRecordModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaintenanceRecordModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaintenanceRecordModel value)  $default,){
final _that = this;
switch (_that) {
case _MaintenanceRecordModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaintenanceRecordModel value)?  $default,){
final _that = this;
switch (_that) {
case _MaintenanceRecordModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'machine_id')  String machineId,  String title, @JsonKey(name: 'maintenance_type')  String maintenanceType,  String? description, @JsonKey(name: 'root_cause')  String? rootCause, @JsonKey(name: 'technician_name')  String? technicianName, @JsonKey(name: 'downtime_hours')  double downtimeHours,  double cost,  String status, @JsonKey(name: 'parts_replaced')  List<dynamic> partsReplaced,  String? notes, @JsonKey(name: 'performed_at')  String? performedAt, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaintenanceRecordModel() when $default != null:
return $default(_that.id,_that.machineId,_that.title,_that.maintenanceType,_that.description,_that.rootCause,_that.technicianName,_that.downtimeHours,_that.cost,_that.status,_that.partsReplaced,_that.notes,_that.performedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'machine_id')  String machineId,  String title, @JsonKey(name: 'maintenance_type')  String maintenanceType,  String? description, @JsonKey(name: 'root_cause')  String? rootCause, @JsonKey(name: 'technician_name')  String? technicianName, @JsonKey(name: 'downtime_hours')  double downtimeHours,  double cost,  String status, @JsonKey(name: 'parts_replaced')  List<dynamic> partsReplaced,  String? notes, @JsonKey(name: 'performed_at')  String? performedAt, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _MaintenanceRecordModel():
return $default(_that.id,_that.machineId,_that.title,_that.maintenanceType,_that.description,_that.rootCause,_that.technicianName,_that.downtimeHours,_that.cost,_that.status,_that.partsReplaced,_that.notes,_that.performedAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'machine_id')  String machineId,  String title, @JsonKey(name: 'maintenance_type')  String maintenanceType,  String? description, @JsonKey(name: 'root_cause')  String? rootCause, @JsonKey(name: 'technician_name')  String? technicianName, @JsonKey(name: 'downtime_hours')  double downtimeHours,  double cost,  String status, @JsonKey(name: 'parts_replaced')  List<dynamic> partsReplaced,  String? notes, @JsonKey(name: 'performed_at')  String? performedAt, @JsonKey(name: 'created_at')  String? createdAt, @JsonKey(name: 'updated_at')  String? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _MaintenanceRecordModel() when $default != null:
return $default(_that.id,_that.machineId,_that.title,_that.maintenanceType,_that.description,_that.rootCause,_that.technicianName,_that.downtimeHours,_that.cost,_that.status,_that.partsReplaced,_that.notes,_that.performedAt,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaintenanceRecordModel implements MaintenanceRecordModel {
  const _MaintenanceRecordModel({required this.id, @JsonKey(name: 'machine_id') required this.machineId, required this.title, @JsonKey(name: 'maintenance_type') this.maintenanceType = 'Preventive', this.description, @JsonKey(name: 'root_cause') this.rootCause, @JsonKey(name: 'technician_name') this.technicianName, @JsonKey(name: 'downtime_hours') this.downtimeHours = 0.0, this.cost = 0.0, this.status = 'Completed', @JsonKey(name: 'parts_replaced') final  List<dynamic> partsReplaced = const [], this.notes, @JsonKey(name: 'performed_at') this.performedAt, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt}): _partsReplaced = partsReplaced;
  factory _MaintenanceRecordModel.fromJson(Map<String, dynamic> json) => _$MaintenanceRecordModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'machine_id') final  String machineId;
@override final  String title;
@override@JsonKey(name: 'maintenance_type') final  String maintenanceType;
@override final  String? description;
@override@JsonKey(name: 'root_cause') final  String? rootCause;
@override@JsonKey(name: 'technician_name') final  String? technicianName;
@override@JsonKey(name: 'downtime_hours') final  double downtimeHours;
@override@JsonKey() final  double cost;
@override@JsonKey() final  String status;
 final  List<dynamic> _partsReplaced;
@override@JsonKey(name: 'parts_replaced') List<dynamic> get partsReplaced {
  if (_partsReplaced is EqualUnmodifiableListView) return _partsReplaced;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_partsReplaced);
}

@override final  String? notes;
@override@JsonKey(name: 'performed_at') final  String? performedAt;
@override@JsonKey(name: 'created_at') final  String? createdAt;
@override@JsonKey(name: 'updated_at') final  String? updatedAt;

/// Create a copy of MaintenanceRecordModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaintenanceRecordModelCopyWith<_MaintenanceRecordModel> get copyWith => __$MaintenanceRecordModelCopyWithImpl<_MaintenanceRecordModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaintenanceRecordModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaintenanceRecordModel&&(identical(other.id, id) || other.id == id)&&(identical(other.machineId, machineId) || other.machineId == machineId)&&(identical(other.title, title) || other.title == title)&&(identical(other.maintenanceType, maintenanceType) || other.maintenanceType == maintenanceType)&&(identical(other.description, description) || other.description == description)&&(identical(other.rootCause, rootCause) || other.rootCause == rootCause)&&(identical(other.technicianName, technicianName) || other.technicianName == technicianName)&&(identical(other.downtimeHours, downtimeHours) || other.downtimeHours == downtimeHours)&&(identical(other.cost, cost) || other.cost == cost)&&(identical(other.status, status) || other.status == status)&&const DeepCollectionEquality().equals(other._partsReplaced, _partsReplaced)&&(identical(other.notes, notes) || other.notes == notes)&&(identical(other.performedAt, performedAt) || other.performedAt == performedAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,machineId,title,maintenanceType,description,rootCause,technicianName,downtimeHours,cost,status,const DeepCollectionEquality().hash(_partsReplaced),notes,performedAt,createdAt,updatedAt);

@override
String toString() {
  return 'MaintenanceRecordModel(id: $id, machineId: $machineId, title: $title, maintenanceType: $maintenanceType, description: $description, rootCause: $rootCause, technicianName: $technicianName, downtimeHours: $downtimeHours, cost: $cost, status: $status, partsReplaced: $partsReplaced, notes: $notes, performedAt: $performedAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$MaintenanceRecordModelCopyWith<$Res> implements $MaintenanceRecordModelCopyWith<$Res> {
  factory _$MaintenanceRecordModelCopyWith(_MaintenanceRecordModel value, $Res Function(_MaintenanceRecordModel) _then) = __$MaintenanceRecordModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'machine_id') String machineId, String title,@JsonKey(name: 'maintenance_type') String maintenanceType, String? description,@JsonKey(name: 'root_cause') String? rootCause,@JsonKey(name: 'technician_name') String? technicianName,@JsonKey(name: 'downtime_hours') double downtimeHours, double cost, String status,@JsonKey(name: 'parts_replaced') List<dynamic> partsReplaced, String? notes,@JsonKey(name: 'performed_at') String? performedAt,@JsonKey(name: 'created_at') String? createdAt,@JsonKey(name: 'updated_at') String? updatedAt
});




}
/// @nodoc
class __$MaintenanceRecordModelCopyWithImpl<$Res>
    implements _$MaintenanceRecordModelCopyWith<$Res> {
  __$MaintenanceRecordModelCopyWithImpl(this._self, this._then);

  final _MaintenanceRecordModel _self;
  final $Res Function(_MaintenanceRecordModel) _then;

/// Create a copy of MaintenanceRecordModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? machineId = null,Object? title = null,Object? maintenanceType = null,Object? description = freezed,Object? rootCause = freezed,Object? technicianName = freezed,Object? downtimeHours = null,Object? cost = null,Object? status = null,Object? partsReplaced = null,Object? notes = freezed,Object? performedAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_MaintenanceRecordModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,machineId: null == machineId ? _self.machineId : machineId // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,maintenanceType: null == maintenanceType ? _self.maintenanceType : maintenanceType // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,rootCause: freezed == rootCause ? _self.rootCause : rootCause // ignore: cast_nullable_to_non_nullable
as String?,technicianName: freezed == technicianName ? _self.technicianName : technicianName // ignore: cast_nullable_to_non_nullable
as String?,downtimeHours: null == downtimeHours ? _self.downtimeHours : downtimeHours // ignore: cast_nullable_to_non_nullable
as double,cost: null == cost ? _self.cost : cost // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,partsReplaced: null == partsReplaced ? _self._partsReplaced : partsReplaced // ignore: cast_nullable_to_non_nullable
as List<dynamic>,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,performedAt: freezed == performedAt ? _self.performedAt : performedAt // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MaintenanceRecordListResponse {

 int get count; List<MaintenanceRecordModel> get records;
/// Create a copy of MaintenanceRecordListResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MaintenanceRecordListResponseCopyWith<MaintenanceRecordListResponse> get copyWith => _$MaintenanceRecordListResponseCopyWithImpl<MaintenanceRecordListResponse>(this as MaintenanceRecordListResponse, _$identity);

  /// Serializes this MaintenanceRecordListResponse to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MaintenanceRecordListResponse&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.records, records));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,count,const DeepCollectionEquality().hash(records));

@override
String toString() {
  return 'MaintenanceRecordListResponse(count: $count, records: $records)';
}


}

/// @nodoc
abstract mixin class $MaintenanceRecordListResponseCopyWith<$Res>  {
  factory $MaintenanceRecordListResponseCopyWith(MaintenanceRecordListResponse value, $Res Function(MaintenanceRecordListResponse) _then) = _$MaintenanceRecordListResponseCopyWithImpl;
@useResult
$Res call({
 int count, List<MaintenanceRecordModel> records
});




}
/// @nodoc
class _$MaintenanceRecordListResponseCopyWithImpl<$Res>
    implements $MaintenanceRecordListResponseCopyWith<$Res> {
  _$MaintenanceRecordListResponseCopyWithImpl(this._self, this._then);

  final MaintenanceRecordListResponse _self;
  final $Res Function(MaintenanceRecordListResponse) _then;

/// Create a copy of MaintenanceRecordListResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? count = null,Object? records = null,}) {
  return _then(_self.copyWith(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,records: null == records ? _self.records : records // ignore: cast_nullable_to_non_nullable
as List<MaintenanceRecordModel>,
  ));
}

}


/// Adds pattern-matching-related methods to [MaintenanceRecordListResponse].
extension MaintenanceRecordListResponsePatterns on MaintenanceRecordListResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MaintenanceRecordListResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MaintenanceRecordListResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MaintenanceRecordListResponse value)  $default,){
final _that = this;
switch (_that) {
case _MaintenanceRecordListResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MaintenanceRecordListResponse value)?  $default,){
final _that = this;
switch (_that) {
case _MaintenanceRecordListResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int count,  List<MaintenanceRecordModel> records)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MaintenanceRecordListResponse() when $default != null:
return $default(_that.count,_that.records);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int count,  List<MaintenanceRecordModel> records)  $default,) {final _that = this;
switch (_that) {
case _MaintenanceRecordListResponse():
return $default(_that.count,_that.records);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int count,  List<MaintenanceRecordModel> records)?  $default,) {final _that = this;
switch (_that) {
case _MaintenanceRecordListResponse() when $default != null:
return $default(_that.count,_that.records);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MaintenanceRecordListResponse implements MaintenanceRecordListResponse {
  const _MaintenanceRecordListResponse({required this.count, required final  List<MaintenanceRecordModel> records}): _records = records;
  factory _MaintenanceRecordListResponse.fromJson(Map<String, dynamic> json) => _$MaintenanceRecordListResponseFromJson(json);

@override final  int count;
 final  List<MaintenanceRecordModel> _records;
@override List<MaintenanceRecordModel> get records {
  if (_records is EqualUnmodifiableListView) return _records;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_records);
}


/// Create a copy of MaintenanceRecordListResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MaintenanceRecordListResponseCopyWith<_MaintenanceRecordListResponse> get copyWith => __$MaintenanceRecordListResponseCopyWithImpl<_MaintenanceRecordListResponse>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MaintenanceRecordListResponseToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _MaintenanceRecordListResponse&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other._records, _records));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,count,const DeepCollectionEquality().hash(_records));

@override
String toString() {
  return 'MaintenanceRecordListResponse(count: $count, records: $records)';
}


}

/// @nodoc
abstract mixin class _$MaintenanceRecordListResponseCopyWith<$Res> implements $MaintenanceRecordListResponseCopyWith<$Res> {
  factory _$MaintenanceRecordListResponseCopyWith(_MaintenanceRecordListResponse value, $Res Function(_MaintenanceRecordListResponse) _then) = __$MaintenanceRecordListResponseCopyWithImpl;
@override @useResult
$Res call({
 int count, List<MaintenanceRecordModel> records
});




}
/// @nodoc
class __$MaintenanceRecordListResponseCopyWithImpl<$Res>
    implements _$MaintenanceRecordListResponseCopyWith<$Res> {
  __$MaintenanceRecordListResponseCopyWithImpl(this._self, this._then);

  final _MaintenanceRecordListResponse _self;
  final $Res Function(_MaintenanceRecordListResponse) _then;

/// Create a copy of MaintenanceRecordListResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? count = null,Object? records = null,}) {
  return _then(_MaintenanceRecordListResponse(
count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,records: null == records ? _self._records : records // ignore: cast_nullable_to_non_nullable
as List<MaintenanceRecordModel>,
  ));
}


}

// dart format on
