import 'package:eazifly/data/models/quiz/post_quiz_with_new_question_model.dart';
import 'package:json_annotation/json_annotation.dart';

class PostQuizWithNewQuestionEntities {
  @JsonKey(name: "data")
  CreateQuizWithNewQuestionDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  PostQuizWithNewQuestionEntities({
    this.data,
    this.status,
    this.message,
  });
}

class CreateQuizWithNewQuestionDataEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "level")
  String? level;
  @JsonKey(name: "number_of_questions")
  int? numberOfQuestions;
  @JsonKey(name: "program_id")
  int? programId;
  @JsonKey(name: "instructor_id")
  int? instructorId;
  @JsonKey(name: "questions")
  List<PostQuizWithNewQuestionQuestionModel>? questions;
  @JsonKey(name: "deadline")
  DateTime? deadline;
  CreateQuizWithNewQuestionDataEntities({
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

class PostQuizWithNewQuestionQuestionEntities {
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
  List<PostQuizWithNewQuestionOptionModel>? options;
  PostQuizWithNewQuestionQuestionEntities({
    this.id,
    this.title,
    this.type,
    this.level,
    this.mark,
    this.status,
    this.options,
  });
}
class PostQuizWithNewQuestionOptionEntities {
    @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "option_status")
  String? optionStatus;
  PostQuizWithNewQuestionOptionEntities({
    this.id,
    this.title,
    this.optionStatus,
  });
}