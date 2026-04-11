import 'package:eazifly/domain/entities/activities/get_activity_by_id_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_activity_by_id_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetActivityByIdModel extends GetActivityByIdEntity {
  GetActivityByIdModel();

  factory GetActivityByIdModel.fromJson(Map<String, dynamic> json) =>
      _$GetActivityByIdModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetActivityByIdModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetActivityByIdDataModel extends GetActivityByIdDataEntity {
  GetActivityByIdDataModel();

  factory GetActivityByIdDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetActivityByIdDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetActivityByIdDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetActivityByIdFlashCardModel extends GetActivityByIdFlashCardEntity {
  GetActivityByIdFlashCardModel();

  factory GetActivityByIdFlashCardModel.fromJson(Map<String, dynamic> json) =>
      _$GetActivityByIdFlashCardModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetActivityByIdFlashCardModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetActivityByIdActivityDetailsModel
    extends GetActivityByIdActivityDetailsEntity {
  GetActivityByIdActivityDetailsModel();

  factory GetActivityByIdActivityDetailsModel.fromJson(
    Map<String, dynamic> json,
  ) => _$GetActivityByIdActivityDetailsModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetActivityByIdActivityDetailsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetActivityByIdQuestionModel extends GetActivityByIdQuestionEntity {
  GetActivityByIdQuestionModel();

  factory GetActivityByIdQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$GetActivityByIdQuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetActivityByIdQuestionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetActivityByIdMediaModel extends GetActivityByIdMediaEntity {
  GetActivityByIdMediaModel();

  factory GetActivityByIdMediaModel.fromJson(Map<String, dynamic> json) =>
      _$GetActivityByIdMediaModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetActivityByIdMediaModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetActivityByIdWordWallModel extends GetActivityByIdWordWallEntity {
  GetActivityByIdWordWallModel();

  factory GetActivityByIdWordWallModel.fromJson(Map<String, dynamic> json) =>
      _$GetActivityByIdWordWallModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetActivityByIdWordWallModelToJson(this);
}
