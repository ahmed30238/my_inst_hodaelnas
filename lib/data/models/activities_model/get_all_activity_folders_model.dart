import 'package:eazifly/data/models/general_models/pagination_model.dart';
import 'package:eazifly/domain/entities/activities/get_all_activity_folder_entity.dart';
import 'package:eazifly/domain/entities/general_entities/pagination_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_all_activity_folders_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllActivityFoldersModel extends GetAllActivityFoldersEntity {
  GetAllActivityFoldersModel();

  factory GetAllActivityFoldersModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllActivityFoldersModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllActivityFoldersModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAllActivityFoldersDatumModel extends GetAllActivityFoldersDatumEntity {
  GetAllActivityFoldersDatumModel();

  factory GetAllActivityFoldersDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllActivityFoldersDatumModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllActivityFoldersDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAllActivityFoldersActivityModel extends GetAllActivityFoldersActivityEntity {
  GetAllActivityFoldersActivityModel();

  factory GetAllActivityFoldersActivityModel.fromJson(
    Map<String, dynamic> json,
  ) => _$GetAllActivityFoldersActivityModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllActivityFoldersActivityModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAllActivityFoldersChildModel extends GetAllActivityFoldersChildEntity {
  GetAllActivityFoldersChildModel();

  factory GetAllActivityFoldersChildModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllActivityFoldersChildModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllActivityFoldersChildModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAllActivityFoldersLinksModel extends GeneralLinksEntity {
  GetAllActivityFoldersLinksModel();

  factory GetAllActivityFoldersLinksModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllActivityFoldersLinksModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAllActivityFoldersLinksModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAllActivityFoldersMetaModel extends GeneralMetaEntity {
  GetAllActivityFoldersMetaModel();

  factory GetAllActivityFoldersMetaModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllActivityFoldersMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllActivityFoldersMetaModelToJson(this);
}
