import 'package:eazifly/domain/entities/get_program_question_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_program_question_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetProgramQuestionsModel extends GetProgramQuestionEntities {
  GetProgramQuestionsModel();

  factory GetProgramQuestionsModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramQuestionsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramQuestionsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramQuestionDatumModel extends GetProgramQuestionDatumEntities {
  GetProgramQuestionDatumModel();

  factory GetProgramQuestionDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramQuestionDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramQuestionDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramQuestionOptionModel extends GetProgramQuestionOptionEntities {
  GetProgramQuestionOptionModel();

  factory GetProgramQuestionOptionModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramQuestionOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramQuestionOptionModelToJson(this);
}
