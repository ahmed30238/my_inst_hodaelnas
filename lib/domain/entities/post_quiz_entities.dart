import 'package:eazifly/data/models/quiz/post_quiz_model.dart';
import 'package:json_annotation/json_annotation.dart';

class PostQuizEntities {
  @JsonKey(name: "data")
  PostQuizDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  PostQuizEntities({
    this.data,
    this.status,
    this.message,
  });
}

class PostQuizDataEntities {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "deadline")
  String? deadline;
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "level")
  String? level;
  @JsonKey(name: "number_of_questions")
  int? numberOfQuestions;
  @JsonKey(name: "program_id")
  int? programId;
  @JsonKey(name: "instructor_id")
  int? instructorId;
  @JsonKey(name: "questions")
  List<PostQuizQuestionModel>? questions;
  PostQuizDataEntities({
    this.id,
    this.level,
    this.numberOfQuestions,
    this.title,
    this.programId,
    this.instructorId,
    this.questions,
    this.deadline,
  });
}

class PostQuizQuestionEntities {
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
  List<PostQuizOptionModel>? options;

  PostQuizQuestionEntities({
    this.id,
    this.title,
    this.type,
    this.level,
    this.mark,
    this.status,
    this.options,
  });
}

class PostQuizOptionEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "option_status")
  String? optionStatus;

  PostQuizOptionEntities({
    this.id,
    this.title,
    this.optionStatus,
  });
}
