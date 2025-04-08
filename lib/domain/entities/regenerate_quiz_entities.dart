import 'package:eazifly/data/models/quiz/regenerate_quiz_model.dart';
import 'package:json_annotation/json_annotation.dart';

class RegenerateQuizEntities {
  @JsonKey(name: "data")
  RegenerateQuizDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  RegenerateQuizEntities({
    this.data,
    this.status,
    this.message,
  });
}

class RegenerateQuizDataEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "level")
  String? level;
  @JsonKey(name: "number_of_questions")
  String? numberOfQuestions;
  @JsonKey(name: "program_id")
  int? programId;
  @JsonKey(name: "instructor_id")
  int? instructorId;
  @JsonKey(name: "questions")
  List<RegenerateQuizQuestionModel>? questions;
  RegenerateQuizDataEntities({
    this.id,
    this.level,
    this.numberOfQuestions,
    this.programId,
    this.instructorId,
    this.questions,
  });
}

class RegenerateQuizQuestionEntities {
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
  List<RegenearteQuizOptionModel>? options;
  RegenerateQuizQuestionEntities({
    this.id,
    this.title,
    this.type,
    this.level,
    this.mark,
    this.status,
    this.options,
  });
}

class RegenerateQuizOptionEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "option_status")
  String? optionStatus;
  RegenerateQuizOptionEntities({
    this.id,
    this.title,
    this.optionStatus,
  });
}
