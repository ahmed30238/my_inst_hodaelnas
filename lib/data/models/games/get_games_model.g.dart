// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_games_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetGamesModel _$GetGamesModelFromJson(Map<String, dynamic> json) =>
    GetGamesModel()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?
      ..meta = json['meta'] == null
          ? null
          : GeneralMetaModel.fromJson(json['meta'] as Map<String, dynamic>)
      ..links = json['links'] == null
          ? null
          : GeneralLinksModel.fromJson(json['links'] as Map<String, dynamic>)
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => GamesDatumModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetGamesModelToJson(GetGamesModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'meta': instance.meta?.toJson(),
      'links': instance.links?.toJson(),
      'data': instance.data?.map((e) => e.toJson()).toList(),
    };

GamesDatumModel _$GamesDatumModelFromJson(Map<String, dynamic> json) =>
    GamesDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..category = json['category'] == null
          ? null
          : GamesModel.fromJson(json['category'] as Map<String, dynamic>)
      ..title = json['title'] as String?
      ..iframeUrl = json['iframe_url'] as String?;

Map<String, dynamic> _$GamesDatumModelToJson(GamesDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'category': instance.category?.toJson(),
      'title': instance.title,
      'iframe_url': instance.iframeUrl,
    };

GamesModel _$GamesModelFromJson(Map<String, dynamic> json) => GamesModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..createdAt = json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String);

Map<String, dynamic> _$GamesModelToJson(GamesModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'created_at': instance.createdAt?.toIso8601String(),
    };
