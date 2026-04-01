import 'package:eazifly/domain/entities/activities/get_folder_by_id_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_folder_by_id_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetFolderByIdModel extends GetFolderByIdEntity {
  GetFolderByIdModel();

  factory GetFolderByIdModel.fromJson(Map<String, dynamic> json) =>
      _$GetFolderByIdModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetFolderByIdModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetFolderByIdDataModel extends GetFolderByIdDataEntity {
  GetFolderByIdDataModel();

  factory GetFolderByIdDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetFolderByIdDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetFolderByIdDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetFolderByIdActivityModel extends GetFolderByIdActivityEntity {
  GetFolderByIdActivityModel();

  factory GetFolderByIdActivityModel.fromJson(Map<String, dynamic> json) =>
      _$GetFolderByIdActivityModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetFolderByIdActivityModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetFolderByIdChildModel extends GetFolderByIdChildEntity {
  GetFolderByIdChildModel();

  factory GetFolderByIdChildModel.fromJson(Map<String, dynamic> json) =>
      _$GetFolderByIdChildModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetFolderByIdChildModelToJson(this);
}