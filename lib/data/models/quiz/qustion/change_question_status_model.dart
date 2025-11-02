import 'package:eazifly/domain/entities/change_question_status_entities.dart';
import 'package:json_annotation/json_annotation.dart';

part 'change_question_status_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ChangeQuestionStatusModel extends ChangeQuestionStatusEntities {
  ChangeQuestionStatusModel();

  factory ChangeQuestionStatusModel.fromJson(Map<String, dynamic> json) =>
      _$ChangeQuestionStatusModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChangeQuestionStatusModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ChangeQuestionDataModel extends ChangeQuestionDataEntities {
  ChangeQuestionDataModel();

  factory ChangeQuestionDataModel.fromJson(Map<String, dynamic> json) =>
      _$ChangeQuestionDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChangeQuestionDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ChangeQuestionStatusOptionModel
    extends ChangeQuestionStatusOptionEntities {
  ChangeQuestionStatusOptionModel();

  factory ChangeQuestionStatusOptionModel.fromJson(Map<String, dynamic> json) =>
      _$ChangeQuestionStatusOptionModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ChangeQuestionStatusOptionModelToJson(this);
}
