// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_word_wall_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllWordWallModel _$GetAllWordWallModelFromJson(Map<String, dynamic> json) =>
    GetAllWordWallModel()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?
      ..meta = json['meta'] == null
          ? null
          : GeneralMetaModel.fromJson(json['meta'] as Map<String, dynamic>)
      ..links = json['links'] == null
          ? null
          : GeneralLinksModel.fromJson(json['links'] as Map<String, dynamic>)
      ..data = (json['data'] as List<dynamic>?)
          ?.map(
            (e) => GetAllWordWallDatumModel.fromJson(e as Map<String, dynamic>),
          )
          .toList();

Map<String, dynamic> _$GetAllWordWallModelToJson(
  GetAllWordWallModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'meta': instance.meta?.toJson(),
  'links': instance.links?.toJson(),
  'data': instance.data?.map((e) => e.toJson()).toList(),
};

GetAllWordWallDatumModel _$GetAllWordWallDatumModelFromJson(
  Map<String, dynamic> json,
) => GetAllWordWallDatumModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..iframeUrl = json['iframe_url'] as String?
  ..activityId = json['activity_id'] as String?
  ..activityDetails = json['activity_details'] == null
      ? null
      : GetAllWordWallActivityDetailsModel.fromJson(
          json['activity_details'] as Map<String, dynamic>,
        );

Map<String, dynamic> _$GetAllWordWallDatumModelToJson(
  GetAllWordWallDatumModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'iframe_url': instance.iframeUrl,
  'activity_id': instance.activityId,
  'activity_details': instance.activityDetails?.toJson(),
};

GetAllWordWallActivityDetailsModel _$GetAllWordWallActivityDetailsModelFromJson(
  Map<String, dynamic> json,
) => GetAllWordWallActivityDetailsModel()
  ..title = json['title'] as String?
  ..activityType = json['activity_type'] as String?;

Map<String, dynamic> _$GetAllWordWallActivityDetailsModelToJson(
  GetAllWordWallActivityDetailsModel instance,
) => <String, dynamic>{
  'title': instance.title,
  'activity_type': instance.activityType,
};
