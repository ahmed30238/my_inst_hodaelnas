import 'package:json_annotation/json_annotation.dart';
import 'package:eazifly/domain/entities/get_quiz_users_answers_entities.dart';

part 'get_quiz_users_answers_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetQuizUsersAnswersModel extends GetQuizUsersAnswersEntity {
  GetQuizUsersAnswersModel();

  factory GetQuizUsersAnswersModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuizUsersAnswersModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuizUsersAnswersModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetQuizUsersAnswersDatumModel extends GetQuizUsersAnswersDatumEntity {
  GetQuizUsersAnswersDatumModel();

  factory GetQuizUsersAnswersDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuizUsersAnswersDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuizUsersAnswersDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetQuizUsersAnswersAnswerModel extends GetQuizUsersAnswersAnswerEntity {
  GetQuizUsersAnswersAnswerModel();

  factory GetQuizUsersAnswersAnswerModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuizUsersAnswersAnswerModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuizUsersAnswersAnswerModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetQuizUsersAnswersQuestionModel
    extends GetQuizUsersAnswersQuestionEntity {
  GetQuizUsersAnswersQuestionModel();

  factory GetQuizUsersAnswersQuestionModel.fromJson(
    Map<String, dynamic> json,
  ) => _$GetQuizUsersAnswersQuestionModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetQuizUsersAnswersQuestionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetQuizUsersAnswersOptionModel extends GetQuizUsersAnswersOptionEntity {
  GetQuizUsersAnswersOptionModel();

  factory GetQuizUsersAnswersOptionModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuizUsersAnswersOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuizUsersAnswersOptionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetQuizUsersAnswersUserModel extends GetQuizUsersAnswersUserEntity {
  GetQuizUsersAnswersUserModel();

  factory GetQuizUsersAnswersUserModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuizUsersAnswersUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuizUsersAnswersUserModelToJson(this);
}
