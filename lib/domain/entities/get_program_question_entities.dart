import 'package:eazifly/data/models/quiz/qustion/get_program_question_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetProgramQuestionEntities {
  @JsonKey(name: "data")
  List<GetProgramQuestionDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  GetProgramQuestionEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetProgramQuestionDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "level")
  String? level;
  @JsonKey(name: "mark")
  int? mark;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "options")
  List<GetProgramQuestionOptionModel>? options;
  GetProgramQuestionDatumEntities({
    this.id,
    this.title,
    this.type,
    this.level,
    this.mark,
    this.status,
    this.options,
  });
}

class GetProgramQuestionOptionEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "option_status")
  String? optionStatus;
  GetProgramQuestionOptionEntities({
    this.id,
    this.title,
    this.optionStatus,
  });
}
