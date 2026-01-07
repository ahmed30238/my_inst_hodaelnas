// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_activity_folders_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllActivityFoldersModel _$GetAllActivityFoldersModelFromJson(
  Map<String, dynamic> json,
) => GetAllActivityFoldersModel();

Map<String, dynamic> _$GetAllActivityFoldersModelToJson(
  GetAllActivityFoldersModel instance,
) => <String, dynamic>{};

GetAllActivityFoldersDatumModel _$GetAllActivityFoldersDatumModelFromJson(
  Map<String, dynamic> json,
) => GetAllActivityFoldersDatumModel();

Map<String, dynamic> _$GetAllActivityFoldersDatumModelToJson(
  GetAllActivityFoldersDatumModel instance,
) => <String, dynamic>{};

GetAllActivityFoldersActivityModel _$GetAllActivityFoldersActivityModelFromJson(
  Map<String, dynamic> json,
) => GetAllActivityFoldersActivityModel();

Map<String, dynamic> _$GetAllActivityFoldersActivityModelToJson(
  GetAllActivityFoldersActivityModel instance,
) => <String, dynamic>{};

GetAllActivityFoldersChildModel _$GetAllActivityFoldersChildModelFromJson(
  Map<String, dynamic> json,
) => GetAllActivityFoldersChildModel();

Map<String, dynamic> _$GetAllActivityFoldersChildModelToJson(
  GetAllActivityFoldersChildModel instance,
) => <String, dynamic>{};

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
