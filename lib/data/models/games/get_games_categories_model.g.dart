// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_games_categories_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetGamesCategoriesModel _$GetGamesCategoriesModelFromJson(
  Map<String, dynamic> json,
) => GetGamesCategoriesModel()
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?
  ..meta = json['meta'] == null
      ? null
      : GeneralMetaModel.fromJson(json['meta'] as Map<String, dynamic>)
  ..links = json['links'] == null
      ? null
      : GeneralLinksModel.fromJson(json['links'] as Map<String, dynamic>)
  ..data = (json['data'] as List<dynamic>?)
      ?.map((e) => GamesModel.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$GetGamesCategoriesModelToJson(
  GetGamesCategoriesModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'meta': instance.meta?.toJson(),
  'links': instance.links?.toJson(),
  'data': instance.data?.map((e) => e.toJson()).toList(),
};
