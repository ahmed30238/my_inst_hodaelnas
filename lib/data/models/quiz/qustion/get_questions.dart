import 'package:eazifly/domain/entities/get_questions_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_questions.g.dart';

@JsonSerializable(explicitToJson: true)
class GetQuestionsModel extends GetQuestionsEntities {
  GetQuestionsModel();

  factory GetQuestionsModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuestionsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuestionsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetQuestionsDataModel extends GetQuestionsDataEntities {
  GetQuestionsDataModel();

  factory GetQuestionsDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetQuestionsDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetQuestionsDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class QuestionOptionModel extends QuestionOptionEntities {
  QuestionOptionModel();

  factory QuestionOptionModel.fromJson(Map<String, dynamic> json) =>
      _$QuestionOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$QuestionOptionModelToJson(this);
}
