// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_activity_folders_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllActivityFoldersModel _$GetAllActivityFoldersModelFromJson(
  Map<String, dynamic> json,
) => GetAllActivityFoldersModel()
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
        (e) =>
            GetAllActivityFoldersDatumModel.fromJson(e as Map<String, dynamic>),
      )
      .toList();

Map<String, dynamic> _$GetAllActivityFoldersModelToJson(
  GetAllActivityFoldersModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'meta': instance.meta?.toJson(),
  'links': instance.links?.toJson(),
  'data': instance.data?.map((e) => e.toJson()).toList(),
};

GetAllActivityFoldersDatumModel _$GetAllActivityFoldersDatumModelFromJson(
  Map<String, dynamic> json,
) => GetAllActivityFoldersDatumModel()
  ..id = (json['id'] as num?)?.toInt()
  ..name = json['name'] as String?
  ..parentId = json['parent_id'] as String?
  ..fullPath = json['full_path'] as String?
  ..parent = json['parent'] == null
      ? null
      : GetAllActivityFoldersChildModel.fromJson(
          json['parent'] as Map<String, dynamic>,
        )
  ..children = (json['children'] as List<dynamic>?)
      ?.map(
        (e) =>
            GetAllActivityFoldersChildModel.fromJson(e as Map<String, dynamic>),
      )
      .toList()
  ..activities = (json['activities'] as List<dynamic>?)
      ?.map(
        (e) => GetAllActivityFoldersActivityModel.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList();

Map<String, dynamic> _$GetAllActivityFoldersDatumModelToJson(
  GetAllActivityFoldersDatumModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'parent_id': instance.parentId,
  'full_path': instance.fullPath,
  'parent': instance.parent?.toJson(),
  'children': instance.children?.map((e) => e.toJson()).toList(),
  'activities': instance.activities?.map((e) => e.toJson()).toList(),
};

GetAllActivityFoldersActivityModel _$GetAllActivityFoldersActivityModelFromJson(
  Map<String, dynamic> json,
) => GetAllActivityFoldersActivityModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..activityType = json['activity_type'] as String?
  ..folderId = json['folder_id'] as String?
  ..programId = (json['program_id'] as num?)?.toInt();

Map<String, dynamic> _$GetAllActivityFoldersActivityModelToJson(
  GetAllActivityFoldersActivityModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'activity_type': instance.activityType,
  'folder_id': instance.folderId,
  'program_id': instance.programId,
};

GetAllActivityFoldersChildModel _$GetAllActivityFoldersChildModelFromJson(
  Map<String, dynamic> json,
) => GetAllActivityFoldersChildModel()
  ..id = (json['id'] as num?)?.toInt()
  ..name = json['name'] as String?
  ..parentId = json['parent_id'] as String?
  ..fullPath = json['full_path'] as String?
  ..parent = json['parent'] == null
      ? null
      : GetAllActivityFoldersChildModel.fromJson(
          json['parent'] as Map<String, dynamic>,
        );

Map<String, dynamic> _$GetAllActivityFoldersChildModelToJson(
  GetAllActivityFoldersChildModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'parent_id': instance.parentId,
  'full_path': instance.fullPath,
  'parent': instance.parent?.toJson(),
};

GetAllActivityFoldersLinksModel _$GetAllActivityFoldersLinksModelFromJson(
  Map<String, dynamic> json,
) => GetAllActivityFoldersLinksModel();

Map<String, dynamic> _$GetAllActivityFoldersLinksModelToJson(
  GetAllActivityFoldersLinksModel instance,
) => <String, dynamic>{};

GetAllActivityFoldersMetaModel _$GetAllActivityFoldersMetaModelFromJson(
  Map<String, dynamic> json,
) => GetAllActivityFoldersMetaModel()
  ..currentPage = (json['current_page'] as num?)?.toInt()
  ..lastPage = (json['last_page'] as num?)?.toInt()
  ..perPage = (json['per_page'] as num?)?.toInt()
  ..total = (json['total'] as num?)?.toInt();

Map<String, dynamic> _$GetAllActivityFoldersMetaModelToJson(
  GetAllActivityFoldersMetaModel instance,
) => <String, dynamic>{
  'current_page': instance.currentPage,
  'last_page': instance.lastPage,
  'per_page': instance.perPage,
  'total': instance.total,
};
