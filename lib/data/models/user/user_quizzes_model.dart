import 'package:eazifly/domain/entities/get_user_quizzes_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'user_quizzes_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetUserQuizzesModel extends GetUserQuizzesEntity {
  GetUserQuizzesModel();

  factory GetUserQuizzesModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserQuizzesModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserQuizzesModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class DatumModel extends DatumEntity {
  DatumModel();

  factory DatumModel.fromJson(Map<String, dynamic> json) =>
      _$DatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$DatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class QuestionModel extends QuestionEntity {
  QuestionModel();

  factory QuestionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$QuestionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class OptionModel extends OptionEntity {
  OptionModel();

  factory OptionModel.fromJson(Map<String, dynamic> json) =>
      _$OptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$OptionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class UserAnswerModel extends UserAnswerEntity {
  UserAnswerModel();

  factory UserAnswerModel.fromJson(Map<String, dynamic> json) =>
      _$UserAnswerModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserAnswerModelToJson(this);
}
