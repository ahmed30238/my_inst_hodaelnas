import 'package:eazifly/domain/entities/regenerate_quiz_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'regenerate_quiz_model.g.dart';

@JsonSerializable(explicitToJson: true)
class RegenerateQuizModel extends RegenerateQuizEntities {
  RegenerateQuizModel();

  factory RegenerateQuizModel.fromJson(Map<String, dynamic> json) =>
      _$RegenerateQuizModelFromJson(json);

  Map<String, dynamic> toJson() => _$RegenerateQuizModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class RegenerateQuizDataModel extends RegenerateQuizDataEntities {
  RegenerateQuizDataModel();

  factory RegenerateQuizDataModel.fromJson(Map<String, dynamic> json) =>
      _$RegenerateQuizDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$RegenerateQuizDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class RegenerateQuizQuestionModel extends RegenerateQuizQuestionEntities {
  RegenerateQuizQuestionModel();

  factory RegenerateQuizQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$RegenerateQuizQuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$RegenerateQuizQuestionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class RegenearteQuizOptionModel extends RegenerateQuizOptionEntities {
  RegenearteQuizOptionModel();

  factory RegenearteQuizOptionModel.fromJson(Map<String, dynamic> json) =>
      _$RegenearteQuizOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$RegenearteQuizOptionModelToJson(this);
}
