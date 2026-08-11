// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'universal_search_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SearchResultItemModel _$SearchResultItemModelFromJson(
  Map<String, dynamic> json,
) => _SearchResultItemModel(
  entityType: json['entity_type'] as String,
  id: json['id'] as String,
  title: json['title'] as String,
  subtitle: json['subtitle'] as String?,
  description: json['description'] as String?,
  relevanceScore: (json['relevance_score'] as num?)?.toDouble() ?? 1.0,
  metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
);

Map<String, dynamic> _$SearchResultItemModelToJson(
  _SearchResultItemModel instance,
) => <String, dynamic>{
  'entity_type': instance.entityType,
  'id': instance.id,
  'title': instance.title,
  'subtitle': instance.subtitle,
  'description': instance.description,
  'relevance_score': instance.relevanceScore,
  'metadata': instance.metadata,
};

_UniversalSearchResponseModel _$UniversalSearchResponseModelFromJson(
  Map<String, dynamic> json,
) => _UniversalSearchResponseModel(
  query: json['query'] as String,
  totalMatches: (json['total_matches'] as num?)?.toInt() ?? 0,
  machines:
      (json['machines'] as List<dynamic>?)
          ?.map(
            (e) => SearchResultItemModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  documents:
      (json['documents'] as List<dynamic>?)
          ?.map(
            (e) => SearchResultItemModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  maintenance:
      (json['maintenance'] as List<dynamic>?)
          ?.map(
            (e) => SearchResultItemModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  spareParts:
      (json['spare_parts'] as List<dynamic>?)
          ?.map(
            (e) => SearchResultItemModel.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const [],
  aiAnswer: json['ai_answer'] as String?,
);

Map<String, dynamic> _$UniversalSearchResponseModelToJson(
  _UniversalSearchResponseModel instance,
) => <String, dynamic>{
  'query': instance.query,
  'total_matches': instance.totalMatches,
  'machines': instance.machines,
  'documents': instance.documents,
  'maintenance': instance.maintenance,
  'spare_parts': instance.spareParts,
  'ai_answer': instance.aiAnswer,
};
