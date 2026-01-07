import 'package:eazifly/data/models/activities_model/get_folder_by_id_model.dart';
import 'package:eazifly/domain/entities/base_entity/base_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class GetFolderByIdEntity extends BaseResponseEntity{
  @JsonKey(name: "data")
  GetFolderByIdDataModel? data;

  GetFolderByIdEntity({
    this.data,
    super.status,
    super.message,
  });
}
// 

class GetFolderByIdDataEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "parent_id")
  dynamic parentId;
  @JsonKey(name: "full_path")
  String? fullPath;
  @JsonKey(name: "parent")
  dynamic parent;
  @JsonKey(name: "children")
  List<GetFolderByIdChildModel>? children;
  @JsonKey(name: "activities")
  List<GetFolderByIdActivityModel>? activities;

  GetFolderByIdDataEntity({
    this.id,
    this.name,
    this.parentId,
    this.fullPath,
    this.parent,
    this.children,
    this.activities,
  });
}

class GetFolderByIdActivityEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "activity_type")
  String? activityType;
  @JsonKey(name: "folder_id")
  String? folderId;

  GetFolderByIdActivityEntity({
    this.id,
    this.title,
    this.activityType,
    this.folderId,
  });
}

class GetFolderByIdChildEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "parent_id")
  String? parentId;
  @JsonKey(name: "full_path")
  String? fullPath;
  @JsonKey(name: "parent")
  GetFolderByIdChildModel? parent;

  GetFolderByIdChildEntity({
    this.id,
    this.name,
    this.parentId,
    this.fullPath,
    this.parent,
  });
}