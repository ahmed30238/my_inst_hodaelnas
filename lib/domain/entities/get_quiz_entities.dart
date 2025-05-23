import 'package:eazifly/data/models/home/edit/quizzes/get_quiz_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetQuizEntities {
  @JsonKey(name: "data")
  GetQuizDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  GetQuizEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetQuizDataEntities {
    @JsonKey(name: "id")
    int? id;
    @JsonKey(name: "title")
    String? title;
    @JsonKey(name: "level")
    String? level;
    @JsonKey(name: "number_of_questions")
    String? numberOfQuestions;
    @JsonKey(name: "program_id")
    int? programId;
    @JsonKey(name: "instructor_id")
    int? instructorId;
    @JsonKey(name: "questions")
    List<GetQuizQuestionModel>? questions;
    @JsonKey(name: "deadline")
    String? deadline;
  GetQuizDataEntities({
    this.id,
    this.title,
    this.level,
    this.numberOfQuestions,
    this.programId,
    this.instructorId,
    this.questions,
    this.deadline,
  });
}

class GetQuizQuestionEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "level")
  String? level;
  @JsonKey(name: "mark")
  String? mark;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "options")
  List<GetQuizOptionModel>? options;
  GetQuizQuestionEntities({
    this.id,
    this.title,
    this.type,
    this.level,
    this.mark,
    this.status,
    this.options,
  });
}

class GetQuizOptionEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "option_status")
  String? optionStatus;
  GetQuizOptionEntities({
    this.id,
    this.title,
    this.optionStatus,
  });
}
