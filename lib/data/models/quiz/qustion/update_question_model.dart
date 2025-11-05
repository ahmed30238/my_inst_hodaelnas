import 'package:eazifly/domain/entities/update_question_entities.dart';
import 'package:json_annotation/json_annotation.dart';

part 'update_question_model.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateQuestionsModel extends UpdateQuestionEntities {
  UpdateQuestionsModel();

  factory UpdateQuestionsModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateQuestionsModelFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateQuestionsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class UpdateQuestionDataModel extends UpdateQuestionDataEntities {
  UpdateQuestionDataModel();

  factory UpdateQuestionDataModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateQuestionDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateQuestionDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class UpdateQuestionOptionModel extends UpdateQuestionOptionEntities {
  UpdateQuestionOptionModel();

  factory UpdateQuestionOptionModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateQuestionOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateQuestionOptionModelToJson(this);
}
