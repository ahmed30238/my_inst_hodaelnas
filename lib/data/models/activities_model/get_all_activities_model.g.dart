// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_activities_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllActivitiesModel _$GetAllActivitiesModelFromJson(
  Map<String, dynamic> json,
) => GetAllActivitiesModel()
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
        (e) => GetAllActivitiesDatumModel.fromJson(e as Map<String, dynamic>),
      )
      .toList();

Map<String, dynamic> _$GetAllActivitiesModelToJson(
  GetAllActivitiesModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'meta': instance.meta?.toJson(),
  'links': instance.links?.toJson(),
  'data': instance.data?.map((e) => e.toJson()).toList(),
};

GetAllActivitiesDatumModel _$GetAllActivitiesDatumModelFromJson(
  Map<String, dynamic> json,
) => GetAllActivitiesDatumModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..activityType = json['activity_type'] as String?
  ..folderId = json['folder_id'] as String?;

Map<String, dynamic> _$GetAllActivitiesDatumModelToJson(
  GetAllActivitiesDatumModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'activity_type': instance.activityType,
  'folder_id': instance.folderId,
};

GetAllActivitiesLinksModel _$GetAllActivitiesLinksModelFromJson(
  Map<String, dynamic> json,
) => GetAllActivitiesLinksModel();

Map<String, dynamic> _$GetAllActivitiesLinksModelToJson(
  GetAllActivitiesLinksModel instance,
) => <String, dynamic>{};

GetAllActivitiesMetaModel _$GetAllActivitiesMetaModelFromJson(
  Map<String, dynamic> json,
) => GetAllActivitiesMetaModel()
  ..currentPage = (json['current_page'] as num?)?.toInt()
  ..lastPage = (json['last_page'] as num?)?.toInt()
  ..perPage = (json['per_page'] as num?)?.toInt()
  ..total = (json['total'] as num?)?.toInt();

Map<String, dynamic> _$GetAllActivitiesMetaModelToJson(
  GetAllActivitiesMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
