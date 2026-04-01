// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_word_wall_by_id_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetWordWallByIdModel _$GetWordWallByIdModelFromJson(
  Map<String, dynamic> json,
) => GetWordWallByIdModel()
  ..data = json['data'] == null
      ? null
      : GetWordWallByIdDataModel.fromJson(json['data'] as Map<String, dynamic>)
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?;

Map<String, dynamic> _$GetWordWallByIdModelToJson(
  GetWordWallByIdModel instance,
) => <String, dynamic>{
  'data': instance.data?.toJson(),
  'status': instance.status,
  'message': instance.message,
};

GetWordWallByIdDataModel _$GetWordWallByIdDataModelFromJson(
  Map<String, dynamic> json,
) => GetWordWallByIdDataModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..iframeUrl = json['iframe_url'] as String?
  ..activityId = json['activity_id'] as String?
  ..activityDetails = json['activity_details'] == null
      ? null
      : GetWordWallByIdActivityDetailsModel.fromJson(
          json['activity_details'] as Map<String, dynamic>,
        );

Map<String, dynamic> _$GetWordWallByIdDataModelToJson(
  GetWordWallByIdDataModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'iframe_url': instance.iframeUrl,
  'activity_id': instance.activityId,
  'activity_details': instance.activityDetails?.toJson(),
};

GetWordWallByIdActivityDetailsModel
_$GetWordWallByIdActivityDetailsModelFromJson(Map<String, dynamic> json) =>
    GetWordWallByIdActivityDetailsModel()
      ..title = json['title'] as String?
      ..activityType = json['activity_type'] as String?;

Map<String, dynamic> _$GetWordWallByIdActivityDetailsModelToJson(
  GetWordWallByIdActivityDetailsModel instance,
) => <String, dynamic>{
  'title': instance.title,
  'activity_type': instance.activityType,
};
