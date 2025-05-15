import 'package:eazifly/domain/entities/post_quiz_with_new_question_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'post_quiz_with_new_question_model.g.dart';

@JsonSerializable(explicitToJson: true)
class CreateQuizWithNewQuestionModel extends PostQuizWithNewQuestionEntities {
  CreateQuizWithNewQuestionModel();

  factory CreateQuizWithNewQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$CreateQuizWithNewQuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$CreateQuizWithNewQuestionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class CreateQuizWithNewQuestionDataModel
    extends CreateQuizWithNewQuestionDataEntities {
  CreateQuizWithNewQuestionDataModel();

  factory CreateQuizWithNewQuestionDataModel.fromJson(
          Map<String, dynamic> json) =>
      _$CreateQuizWithNewQuestionDataModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$CreateQuizWithNewQuestionDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PostQuizWithNewQuestionQuestionModel
    extends PostQuizWithNewQuestionQuestionEntities {
  PostQuizWithNewQuestionQuestionModel();

  factory PostQuizWithNewQuestionQuestionModel.fromJson(
          Map<String, dynamic> json) =>
      _$PostQuizWithNewQuestionQuestionModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PostQuizWithNewQuestionQuestionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PostQuizWithNewQuestionOptionModel
    extends PostQuizWithNewQuestionOptionEntities {
  PostQuizWithNewQuestionOptionModel();

  factory PostQuizWithNewQuestionOptionModel.fromJson(
          Map<String, dynamic> json) =>
      _$PostQuizWithNewQuestionOptionModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$PostQuizWithNewQuestionOptionModelToJson(this);
}
