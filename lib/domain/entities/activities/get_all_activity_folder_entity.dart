import 'package:eazifly/data/models/activities_model/get_all_activity_folders_model.dart';
import 'package:eazifly/domain/entities/base_entity/paginated_response_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class GetAllActivityFoldersEntity extends PaginatedResponseEntity {
  @JsonKey(name: "data")
  List<GetAllActivityFoldersDatumModel>? data;

  GetAllActivityFoldersEntity({
    this.data,
    super.status,
    super.message,
    super.meta,
    super.links,
  });
}

class GetAllActivityFoldersDatumEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "parent_id")
  String? parentId;
  @JsonKey(name: "full_path")
  String? fullPath;
  @JsonKey(name: "parent")
  GetAllActivityFoldersChildModel? parent;
  @JsonKey(name: "children")
  List<GetAllActivityFoldersChildModel>? children;
  @JsonKey(name: "activities")
  List<GetAllActivityFoldersActivityModel>? activities;

  GetAllActivityFoldersDatumEntity({
    this.id,
    this.name,
    this.parentId,
    this.fullPath,
    this.parent,
    this.children,
    this.activities,
  });
}

class GetAllActivityFoldersActivityEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "activity_type")
  String? activityType;
  @JsonKey(name: "folder_id")
  String? folderId;
  @JsonKey(name: "program_id")
  int? programId;

  GetAllActivityFoldersActivityEntity({
    this.id,
    this.title,
    this.activityType,
    this.folderId,
    this.programId,
  });
}

class GetAllActivityFoldersChildEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "parent_id")
  String? parentId;
  @JsonKey(name: "full_path")
  String? fullPath;
  @JsonKey(name: "parent")
  GetAllActivityFoldersChildModel? parent;

  GetAllActivityFoldersChildEntity({
    this.id,
    this.name,
    this.parentId,
    this.fullPath,
    this.parent,
  });
}
