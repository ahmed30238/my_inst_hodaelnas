import 'package:eazifly/domain/entities/get_user_quizzes_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'user_quizzes_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetUserQuizzesModel extends GetUserQuizzesEntities {
  GetUserQuizzesModel();

  factory GetUserQuizzesModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserQuizzesModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserQuizzesModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetUserQuizzesDatum extends GetUserQuizzesDatumEntities {
  GetUserQuizzesDatum();

  factory GetUserQuizzesDatum.fromJson(Map<String, dynamic> json) =>
      _$GetUserQuizzesDatumFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserQuizzesDatumToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetUserQuizzesQuestion extends GetUserQuizzesQuestionEntities {
  GetUserQuizzesQuestion();

  factory GetUserQuizzesQuestion.fromJson(Map<String, dynamic> json) =>
      _$GetUserQuizzesQuestionFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserQuizzesQuestionToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetUserQuizzesOption extends GetUserQuizzesOptionEntities {
  GetUserQuizzesOption();

  factory GetUserQuizzesOption.fromJson(Map<String, dynamic> json) =>
      _$GetUserQuizzesOptionFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserQuizzesOptionToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetUserQuizzesUserAnswer  extends GetUserQuizzesUserAnswerEntities {
  GetUserQuizzesUserAnswer();

  factory GetUserQuizzesUserAnswer.fromJson(Map<String, dynamic> json) =>
      _$GetUserQuizzesUserAnswerFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserQuizzesUserAnswerToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetUserQuizzesQuestionAnswer extends GetUserQuizzesQuestionAnswerEntities {
  GetUserQuizzesQuestionAnswer();

  factory GetUserQuizzesQuestionAnswer.fromJson(Map<String, dynamic> json) =>
      _$GetUserQuizzesQuestionAnswerFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserQuizzesQuestionAnswerToJson(this);
}
