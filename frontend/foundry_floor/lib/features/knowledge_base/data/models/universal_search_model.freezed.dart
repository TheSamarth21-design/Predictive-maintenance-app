// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'universal_search_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchResultItemModel {

@JsonKey(name: 'entity_type') String get entityType; String get id; String get title; String? get subtitle; String? get description;@JsonKey(name: 'relevance_score') double get relevanceScore; Map<String, dynamic> get metadata;
/// Create a copy of SearchResultItemModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchResultItemModelCopyWith<SearchResultItemModel> get copyWith => _$SearchResultItemModelCopyWithImpl<SearchResultItemModel>(this as SearchResultItemModel, _$identity);

  /// Serializes this SearchResultItemModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchResultItemModel&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.description, description) || other.description == description)&&(identical(other.relevanceScore, relevanceScore) || other.relevanceScore == relevanceScore)&&const DeepCollectionEquality().equals(other.metadata, metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,entityType,id,title,subtitle,description,relevanceScore,const DeepCollectionEquality().hash(metadata));

@override
String toString() {
  return 'SearchResultItemModel(entityType: $entityType, id: $id, title: $title, subtitle: $subtitle, description: $description, relevanceScore: $relevanceScore, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class $SearchResultItemModelCopyWith<$Res>  {
  factory $SearchResultItemModelCopyWith(SearchResultItemModel value, $Res Function(SearchResultItemModel) _then) = _$SearchResultItemModelCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'entity_type') String entityType, String id, String title, String? subtitle, String? description,@JsonKey(name: 'relevance_score') double relevanceScore, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$SearchResultItemModelCopyWithImpl<$Res>
    implements $SearchResultItemModelCopyWith<$Res> {
  _$SearchResultItemModelCopyWithImpl(this._self, this._then);

  final SearchResultItemModel _self;
  final $Res Function(SearchResultItemModel) _then;

/// Create a copy of SearchResultItemModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? entityType = null,Object? id = null,Object? title = null,Object? subtitle = freezed,Object? description = freezed,Object? relevanceScore = null,Object? metadata = null,}) {
  return _then(_self.copyWith(
entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,relevanceScore: null == relevanceScore ? _self.relevanceScore : relevanceScore // ignore: cast_nullable_to_non_nullable
as double,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchResultItemModel].
extension SearchResultItemModelPatterns on SearchResultItemModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchResultItemModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchResultItemModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchResultItemModel value)  $default,){
final _that = this;
switch (_that) {
case _SearchResultItemModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchResultItemModel value)?  $default,){
final _that = this;
switch (_that) {
case _SearchResultItemModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'entity_type')  String entityType,  String id,  String title,  String? subtitle,  String? description, @JsonKey(name: 'relevance_score')  double relevanceScore,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchResultItemModel() when $default != null:
return $default(_that.entityType,_that.id,_that.title,_that.subtitle,_that.description,_that.relevanceScore,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'entity_type')  String entityType,  String id,  String title,  String? subtitle,  String? description, @JsonKey(name: 'relevance_score')  double relevanceScore,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _SearchResultItemModel():
return $default(_that.entityType,_that.id,_that.title,_that.subtitle,_that.description,_that.relevanceScore,_that.metadata);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'entity_type')  String entityType,  String id,  String title,  String? subtitle,  String? description, @JsonKey(name: 'relevance_score')  double relevanceScore,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _SearchResultItemModel() when $default != null:
return $default(_that.entityType,_that.id,_that.title,_that.subtitle,_that.description,_that.relevanceScore,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _SearchResultItemModel implements SearchResultItemModel {
  const _SearchResultItemModel({@JsonKey(name: 'entity_type') required this.entityType, required this.id, required this.title, this.subtitle, this.description, @JsonKey(name: 'relevance_score') this.relevanceScore = 1.0, final  Map<String, dynamic> metadata = const {}}): _metadata = metadata;
  factory _SearchResultItemModel.fromJson(Map<String, dynamic> json) => _$SearchResultItemModelFromJson(json);

@override@JsonKey(name: 'entity_type') final  String entityType;
@override final  String id;
@override final  String title;
@override final  String? subtitle;
@override final  String? description;
@override@JsonKey(name: 'relevance_score') final  double relevanceScore;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of SearchResultItemModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchResultItemModelCopyWith<_SearchResultItemModel> get copyWith => __$SearchResultItemModelCopyWithImpl<_SearchResultItemModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SearchResultItemModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchResultItemModel&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.description, description) || other.description == description)&&(identical(other.relevanceScore, relevanceScore) || other.relevanceScore == relevanceScore)&&const DeepCollectionEquality().equals(other._metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,entityType,id,title,subtitle,description,relevanceScore,const DeepCollectionEquality().hash(_metadata));

@override
String toString() {
  return 'SearchResultItemModel(entityType: $entityType, id: $id, title: $title, subtitle: $subtitle, description: $description, relevanceScore: $relevanceScore, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$SearchResultItemModelCopyWith<$Res> implements $SearchResultItemModelCopyWith<$Res> {
  factory _$SearchResultItemModelCopyWith(_SearchResultItemModel value, $Res Function(_SearchResultItemModel) _then) = __$SearchResultItemModelCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'entity_type') String entityType, String id, String title, String? subtitle, String? description,@JsonKey(name: 'relevance_score') double relevanceScore, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$SearchResultItemModelCopyWithImpl<$Res>
    implements _$SearchResultItemModelCopyWith<$Res> {
  __$SearchResultItemModelCopyWithImpl(this._self, this._then);

  final _SearchResultItemModel _self;
  final $Res Function(_SearchResultItemModel) _then;

/// Create a copy of SearchResultItemModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? entityType = null,Object? id = null,Object? title = null,Object? subtitle = freezed,Object? description = freezed,Object? relevanceScore = null,Object? metadata = null,}) {
  return _then(_SearchResultItemModel(
entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,relevanceScore: null == relevanceScore ? _self.relevanceScore : relevanceScore // ignore: cast_nullable_to_non_nullable
as double,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}


/// @nodoc
mixin _$UniversalSearchResponseModel {

 String get query;@JsonKey(name: 'total_matches') int get totalMatches; List<SearchResultItemModel> get machines; List<SearchResultItemModel> get documents; List<SearchResultItemModel> get maintenance;@JsonKey(name: 'spare_parts') List<SearchResultItemModel> get spareParts;@JsonKey(name: 'ai_answer') String? get aiAnswer;
/// Create a copy of UniversalSearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UniversalSearchResponseModelCopyWith<UniversalSearchResponseModel> get copyWith => _$UniversalSearchResponseModelCopyWithImpl<UniversalSearchResponseModel>(this as UniversalSearchResponseModel, _$identity);

  /// Serializes this UniversalSearchResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UniversalSearchResponseModel&&(identical(other.query, query) || other.query == query)&&(identical(other.totalMatches, totalMatches) || other.totalMatches == totalMatches)&&const DeepCollectionEquality().equals(other.machines, machines)&&const DeepCollectionEquality().equals(other.documents, documents)&&const DeepCollectionEquality().equals(other.maintenance, maintenance)&&const DeepCollectionEquality().equals(other.spareParts, spareParts)&&(identical(other.aiAnswer, aiAnswer) || other.aiAnswer == aiAnswer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,query,totalMatches,const DeepCollectionEquality().hash(machines),const DeepCollectionEquality().hash(documents),const DeepCollectionEquality().hash(maintenance),const DeepCollectionEquality().hash(spareParts),aiAnswer);

@override
String toString() {
  return 'UniversalSearchResponseModel(query: $query, totalMatches: $totalMatches, machines: $machines, documents: $documents, maintenance: $maintenance, spareParts: $spareParts, aiAnswer: $aiAnswer)';
}


}

/// @nodoc
abstract mixin class $UniversalSearchResponseModelCopyWith<$Res>  {
  factory $UniversalSearchResponseModelCopyWith(UniversalSearchResponseModel value, $Res Function(UniversalSearchResponseModel) _then) = _$UniversalSearchResponseModelCopyWithImpl;
@useResult
$Res call({
 String query,@JsonKey(name: 'total_matches') int totalMatches, List<SearchResultItemModel> machines, List<SearchResultItemModel> documents, List<SearchResultItemModel> maintenance,@JsonKey(name: 'spare_parts') List<SearchResultItemModel> spareParts,@JsonKey(name: 'ai_answer') String? aiAnswer
});




}
/// @nodoc
class _$UniversalSearchResponseModelCopyWithImpl<$Res>
    implements $UniversalSearchResponseModelCopyWith<$Res> {
  _$UniversalSearchResponseModelCopyWithImpl(this._self, this._then);

  final UniversalSearchResponseModel _self;
  final $Res Function(UniversalSearchResponseModel) _then;

/// Create a copy of UniversalSearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? totalMatches = null,Object? machines = null,Object? documents = null,Object? maintenance = null,Object? spareParts = null,Object? aiAnswer = freezed,}) {
  return _then(_self.copyWith(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,totalMatches: null == totalMatches ? _self.totalMatches : totalMatches // ignore: cast_nullable_to_non_nullable
as int,machines: null == machines ? _self.machines : machines // ignore: cast_nullable_to_non_nullable
as List<SearchResultItemModel>,documents: null == documents ? _self.documents : documents // ignore: cast_nullable_to_non_nullable
as List<SearchResultItemModel>,maintenance: null == maintenance ? _self.maintenance : maintenance // ignore: cast_nullable_to_non_nullable
as List<SearchResultItemModel>,spareParts: null == spareParts ? _self.spareParts : spareParts // ignore: cast_nullable_to_non_nullable
as List<SearchResultItemModel>,aiAnswer: freezed == aiAnswer ? _self.aiAnswer : aiAnswer // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UniversalSearchResponseModel].
extension UniversalSearchResponseModelPatterns on UniversalSearchResponseModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UniversalSearchResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UniversalSearchResponseModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UniversalSearchResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _UniversalSearchResponseModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UniversalSearchResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _UniversalSearchResponseModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query, @JsonKey(name: 'total_matches')  int totalMatches,  List<SearchResultItemModel> machines,  List<SearchResultItemModel> documents,  List<SearchResultItemModel> maintenance, @JsonKey(name: 'spare_parts')  List<SearchResultItemModel> spareParts, @JsonKey(name: 'ai_answer')  String? aiAnswer)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UniversalSearchResponseModel() when $default != null:
return $default(_that.query,_that.totalMatches,_that.machines,_that.documents,_that.maintenance,_that.spareParts,_that.aiAnswer);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query, @JsonKey(name: 'total_matches')  int totalMatches,  List<SearchResultItemModel> machines,  List<SearchResultItemModel> documents,  List<SearchResultItemModel> maintenance, @JsonKey(name: 'spare_parts')  List<SearchResultItemModel> spareParts, @JsonKey(name: 'ai_answer')  String? aiAnswer)  $default,) {final _that = this;
switch (_that) {
case _UniversalSearchResponseModel():
return $default(_that.query,_that.totalMatches,_that.machines,_that.documents,_that.maintenance,_that.spareParts,_that.aiAnswer);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query, @JsonKey(name: 'total_matches')  int totalMatches,  List<SearchResultItemModel> machines,  List<SearchResultItemModel> documents,  List<SearchResultItemModel> maintenance, @JsonKey(name: 'spare_parts')  List<SearchResultItemModel> spareParts, @JsonKey(name: 'ai_answer')  String? aiAnswer)?  $default,) {final _that = this;
switch (_that) {
case _UniversalSearchResponseModel() when $default != null:
return $default(_that.query,_that.totalMatches,_that.machines,_that.documents,_that.maintenance,_that.spareParts,_that.aiAnswer);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UniversalSearchResponseModel implements UniversalSearchResponseModel {
  const _UniversalSearchResponseModel({required this.query, @JsonKey(name: 'total_matches') this.totalMatches = 0, final  List<SearchResultItemModel> machines = const [], final  List<SearchResultItemModel> documents = const [], final  List<SearchResultItemModel> maintenance = const [], @JsonKey(name: 'spare_parts') final  List<SearchResultItemModel> spareParts = const [], @JsonKey(name: 'ai_answer') this.aiAnswer}): _machines = machines,_documents = documents,_maintenance = maintenance,_spareParts = spareParts;
  factory _UniversalSearchResponseModel.fromJson(Map<String, dynamic> json) => _$UniversalSearchResponseModelFromJson(json);

@override final  String query;
@override@JsonKey(name: 'total_matches') final  int totalMatches;
 final  List<SearchResultItemModel> _machines;
@override@JsonKey() List<SearchResultItemModel> get machines {
  if (_machines is EqualUnmodifiableListView) return _machines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_machines);
}

 final  List<SearchResultItemModel> _documents;
@override@JsonKey() List<SearchResultItemModel> get documents {
  if (_documents is EqualUnmodifiableListView) return _documents;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_documents);
}

 final  List<SearchResultItemModel> _maintenance;
@override@JsonKey() List<SearchResultItemModel> get maintenance {
  if (_maintenance is EqualUnmodifiableListView) return _maintenance;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_maintenance);
}

 final  List<SearchResultItemModel> _spareParts;
@override@JsonKey(name: 'spare_parts') List<SearchResultItemModel> get spareParts {
  if (_spareParts is EqualUnmodifiableListView) return _spareParts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_spareParts);
}

@override@JsonKey(name: 'ai_answer') final  String? aiAnswer;

/// Create a copy of UniversalSearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UniversalSearchResponseModelCopyWith<_UniversalSearchResponseModel> get copyWith => __$UniversalSearchResponseModelCopyWithImpl<_UniversalSearchResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UniversalSearchResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UniversalSearchResponseModel&&(identical(other.query, query) || other.query == query)&&(identical(other.totalMatches, totalMatches) || other.totalMatches == totalMatches)&&const DeepCollectionEquality().equals(other._machines, _machines)&&const DeepCollectionEquality().equals(other._documents, _documents)&&const DeepCollectionEquality().equals(other._maintenance, _maintenance)&&const DeepCollectionEquality().equals(other._spareParts, _spareParts)&&(identical(other.aiAnswer, aiAnswer) || other.aiAnswer == aiAnswer));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,query,totalMatches,const DeepCollectionEquality().hash(_machines),const DeepCollectionEquality().hash(_documents),const DeepCollectionEquality().hash(_maintenance),const DeepCollectionEquality().hash(_spareParts),aiAnswer);

@override
String toString() {
  return 'UniversalSearchResponseModel(query: $query, totalMatches: $totalMatches, machines: $machines, documents: $documents, maintenance: $maintenance, spareParts: $spareParts, aiAnswer: $aiAnswer)';
}


}

/// @nodoc
abstract mixin class _$UniversalSearchResponseModelCopyWith<$Res> implements $UniversalSearchResponseModelCopyWith<$Res> {
  factory _$UniversalSearchResponseModelCopyWith(_UniversalSearchResponseModel value, $Res Function(_UniversalSearchResponseModel) _then) = __$UniversalSearchResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String query,@JsonKey(name: 'total_matches') int totalMatches, List<SearchResultItemModel> machines, List<SearchResultItemModel> documents, List<SearchResultItemModel> maintenance,@JsonKey(name: 'spare_parts') List<SearchResultItemModel> spareParts,@JsonKey(name: 'ai_answer') String? aiAnswer
});




}
/// @nodoc
class __$UniversalSearchResponseModelCopyWithImpl<$Res>
    implements _$UniversalSearchResponseModelCopyWith<$Res> {
  __$UniversalSearchResponseModelCopyWithImpl(this._self, this._then);

  final _UniversalSearchResponseModel _self;
  final $Res Function(_UniversalSearchResponseModel) _then;

/// Create a copy of UniversalSearchResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? totalMatches = null,Object? machines = null,Object? documents = null,Object? maintenance = null,Object? spareParts = null,Object? aiAnswer = freezed,}) {
  return _then(_UniversalSearchResponseModel(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,totalMatches: null == totalMatches ? _self.totalMatches : totalMatches // ignore: cast_nullable_to_non_nullable
as int,machines: null == machines ? _self._machines : machines // ignore: cast_nullable_to_non_nullable
as List<SearchResultItemModel>,documents: null == documents ? _self._documents : documents // ignore: cast_nullable_to_non_nullable
as List<SearchResultItemModel>,maintenance: null == maintenance ? _self._maintenance : maintenance // ignore: cast_nullable_to_non_nullable
as List<SearchResultItemModel>,spareParts: null == spareParts ? _self._spareParts : spareParts // ignore: cast_nullable_to_non_nullable
as List<SearchResultItemModel>,aiAnswer: freezed == aiAnswer ? _self.aiAnswer : aiAnswer // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
