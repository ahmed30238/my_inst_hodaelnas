// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_folder_by_id_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetFolderByIdModel _$GetFolderByIdModelFromJson(Map<String, dynamic> json) =>
    GetFolderByIdModel()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?
      ..data = json['data'] == null
          ? null
          : GetFolderByIdDataModel.fromJson(
              json['data'] as Map<String, dynamic>,
            );

Map<String, dynamic> _$GetFolderByIdModelToJson(GetFolderByIdModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.toJson(),
    };

GetFolderByIdDataModel _$GetFolderByIdDataModelFromJson(
  Map<String, dynamic> json,
) => GetFolderByIdDataModel()
  ..id = (json['id'] as num?)?.toInt()
  ..name = json['name'] as String?
  ..parentId = json['parent_id']
  ..fullPath = json['full_path'] as String?
  ..parent = json['parent']
  ..children = (json['children'] as List<dynamic>?)
      ?.map((e) => GetFolderByIdChildModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..activities = (json['activities'] as List<dynamic>?)
      ?.map(
        (e) => GetFolderByIdActivityModel.fromJson(e as Map<String, dynamic>),
      )
      .toList();

Map<String, dynamic> _$GetFolderByIdDataModelToJson(
  GetFolderByIdDataModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'parent_id': instance.parentId,
  'full_path': instance.fullPath,
  'parent': instance.parent,
  'children': instance.children?.map((e) => e.toJson()).toList(),
  'activities': instance.activities?.map((e) => e.toJson()).toList(),
};

GetFolderByIdActivityModel _$GetFolderByIdActivityModelFromJson(
  Map<String, dynamic> json,
) => GetFolderByIdActivityModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..activityType = json['activity_type'] as String?
  ..folderId = json['folder_id'] as String?;

Map<String, dynamic> _$GetFolderByIdActivityModelToJson(
  GetFolderByIdActivityModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'activity_type': instance.activityType,
  'folder_id': instance.folderId,
};

GetFolderByIdChildModel _$GetFolderByIdChildModelFromJson(
  Map<String, dynamic> json,
) => GetFolderByIdChildModel()
  ..id = (json['id'] as num?)?.toInt()
  ..name = json['name'] as String?
  ..parentId = json['parent_id'] as String?
  ..fullPath = json['full_path'] as String?
  ..parent = json['parent'] == null
      ? null
      : GetFolderByIdChildModel.fromJson(
          json['parent'] as Map<String, dynamic>,
        );

Map<String, dynamic> _$GetFolderByIdChildModelToJson(
  GetFolderByIdChildModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'parent_id': instance.parentId,
  'full_path': instance.fullPath,
  'parent': instance.parent?.toJson(),
};
