// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_file_by_id_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetFileByIdModel _$GetFileByIdModelFromJson(Map<String, dynamic> json) =>
    GetFileByIdModel()
      ..data = json['data'] == null
          ? null
          : GetFileByIdDataModel.fromJson(json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetFileByIdModelToJson(GetFileByIdModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

GetFileByIdDataModel _$GetFileByIdDataModelFromJson(
  Map<String, dynamic> json,
) => GetFileByIdDataModel()
  ..id = (json['id'] as num?)?.toInt()
  ..activityId = json['activity_id'] as String?
  ..fileName = json['file_name'] as String?
  ..fileType = json['file_type'] as String?
  ..fileUrl = json['file_url'] as String?;

Map<String, dynamic> _$GetFileByIdDataModelToJson(
  GetFileByIdDataModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'activity_id': instance.activityId,
  'file_name': instance.fileName,
  'file_type': instance.fileType,
  'file_url': instance.fileUrl,
};
