import 'package:eazifly/domain/entities/activities/search/search_activity_and_folders_entity.dart';
import 'package:json_annotation/json_annotation.dart';
part 'search_activity_and_folders_model.g.dart';

@JsonSerializable(explicitToJson: true)
class SearchActivityAndFoldersModel extends SearchActivityAndFoldersEntity {
  SearchActivityAndFoldersModel();

  factory SearchActivityAndFoldersModel.fromJson(Map<String, dynamic> json) =>
      _$SearchActivityAndFoldersModelFromJson(json);

  Map<String, dynamic> toJson() => _$SearchActivityAndFoldersModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SearchActivityAndFoldersDataModel
    extends SearchActivityAndFoldersDataEntity {
  SearchActivityAndFoldersDataModel();

  factory SearchActivityAndFoldersDataModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SearchActivityAndFoldersDataModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SearchActivityAndFoldersDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SearchActivityAndFoldersFolderModel
    extends SearchActivityAndFoldersFolderEntity {
  SearchActivityAndFoldersFolderModel();

  factory SearchActivityAndFoldersFolderModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SearchActivityAndFoldersFolderModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SearchActivityAndFoldersFolderModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SearchActivityAndFoldersActivityModel
    extends SearchActivityAndFoldersActivityEntity {
  SearchActivityAndFoldersActivityModel();

  factory SearchActivityAndFoldersActivityModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SearchActivityAndFoldersActivityModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SearchActivityAndFoldersActivityModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SearchActivityAndFoldersFileElementModel
    extends SearchActivityAndFoldersFileElementEntity {
  SearchActivityAndFoldersFileElementModel();

  factory SearchActivityAndFoldersFileElementModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SearchActivityAndFoldersFileElementModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SearchActivityAndFoldersFileElementModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SearchActivityAndFoldersFlashCardModel
    extends SearchActivityAndFoldersFlashCardEntity {
  SearchActivityAndFoldersFlashCardModel();

  factory SearchActivityAndFoldersFlashCardModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SearchActivityAndFoldersFlashCardModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SearchActivityAndFoldersFlashCardModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SearchActivityAndFoldersQuestionModel
    extends SearchActivityAndFoldersQuestionEntity {
  SearchActivityAndFoldersQuestionModel();

  factory SearchActivityAndFoldersQuestionModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SearchActivityAndFoldersQuestionModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SearchActivityAndFoldersQuestionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SearchActivityAndFoldersMediaModel
    extends SearchActivityAndFoldersMediaEntity {
  SearchActivityAndFoldersMediaModel();

  factory SearchActivityAndFoldersMediaModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SearchActivityAndFoldersMediaModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SearchActivityAndFoldersMediaModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SearchActivityAndFoldersChildModel
    extends SearchActivityAndFoldersChildEntity {
  SearchActivityAndFoldersChildModel();

  factory SearchActivityAndFoldersChildModel.fromJson(
    Map<String, dynamic> json,
  ) => _$SearchActivityAndFoldersChildModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$SearchActivityAndFoldersChildModelToJson(this);
}
