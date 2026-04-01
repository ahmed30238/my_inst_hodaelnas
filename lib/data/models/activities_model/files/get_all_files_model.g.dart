// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_files_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllFilesModel _$GetAllFilesModelFromJson(Map<String, dynamic> json) =>
    GetAllFilesModel()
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
            (e) => GetAllFilesDatumModel.fromJson(e as Map<String, dynamic>),
          )
          .toList();

Map<String, dynamic> _$GetAllFilesModelToJson(GetAllFilesModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'meta': instance.meta?.toJson(),
      'links': instance.links?.toJson(),
      'data': instance.data?.map((e) => e.toJson()).toList(),
    };

GetAllFilesDatumModel _$GetAllFilesDatumModelFromJson(
  Map<String, dynamic> json,
) => GetAllFilesDatumModel()
  ..id = (json['id'] as num?)?.toInt()
  ..activityId = json['activity_id'] as String?
  ..fileName = json['file_name'] as String?
  ..fileType = json['file_type'] as String?
  ..fileUrl = json['file_url'] as String?;

Map<String, dynamic> _$GetAllFilesDatumModelToJson(
  GetAllFilesDatumModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'activity_id': instance.activityId,
  'file_name': instance.fileName,
  'file_type': instance.fileType,
  'file_url': instance.fileUrl,
};
