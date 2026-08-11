import 'package:freezed_annotation/freezed_annotation.dart';

part 'universal_search_model.freezed.dart';
part 'universal_search_model.g.dart';

@freezed
abstract class SearchResultItemModel with _$SearchResultItemModel {
  const factory SearchResultItemModel({
    @JsonKey(name: 'entity_type') required String entityType,
    required String id,
    required String title,
    String? subtitle,
    String? description,
    @JsonKey(name: 'relevance_score') @Default(1.0) double relevanceScore,
    @Default({}) Map<String, dynamic> metadata,
  }) = _SearchResultItemModel;

  factory SearchResultItemModel.fromJson(Map<String, dynamic> json) =>
      _$SearchResultItemModelFromJson(json);
}

@freezed
abstract class UniversalSearchResponseModel with _$UniversalSearchResponseModel {
  const factory UniversalSearchResponseModel({
    required String query,
    @JsonKey(name: 'total_matches') @Default(0) int totalMatches,
    @Default([]) List<SearchResultItemModel> machines,
    @Default([]) List<SearchResultItemModel> documents,
    @Default([]) List<SearchResultItemModel> maintenance,
    @JsonKey(name: 'spare_parts') @Default([]) List<SearchResultItemModel> spareParts,
    @JsonKey(name: 'ai_answer') String? aiAnswer,
  }) = _UniversalSearchResponseModel;

  factory UniversalSearchResponseModel.fromJson(Map<String, dynamic> json) =>
      _$UniversalSearchResponseModelFromJson(json);
}
