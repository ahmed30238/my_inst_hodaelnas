import 'package:eazifly/data/models/user/user_quizzes_model.dart';
import 'package:json_annotation/json_annotation.dart';

// ================ ENTITIES ================

class GetUserQuizzesEntity {
  @JsonKey(name: "data")
  List<DatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetUserQuizzesEntity({
    this.data,
    this.status,
    this.message,
  });
}

class DatumEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "level")
  String? level;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "number_of_questions")
  String? numberOfQuestions;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "program_id")
  int? programId;
  @JsonKey(name: "instructor_id")
  int? instructorId;
  @JsonKey(name: "questions")
  List<QuestionModel>? questions;
  @JsonKey(name: "user_answer")
  UserAnswerModel? userAnswer;

  DatumEntity({
    this.id,
    this.level,
    this.title,
    this.numberOfQuestions,
    this.createdAt,
    this.programId,
    this.instructorId,
    this.questions,
    this.userAnswer,
  });
}

class QuestionEntity {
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
  List<OptionModel>? options;

  QuestionEntity({
    this.id,
    this.title,
    this.type,
    this.level,
    this.mark,
    this.status,
    this.options,
  });
}

class OptionEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "option_status")
  String? optionStatus;

  OptionEntity({
    this.id,
    this.title,
    this.optionStatus,
  });
}

class UserAnswerEntity {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "total_mark")
  String? totalMark;
  @JsonKey(name: "full_mark")
  String? fullMark;
  @JsonKey(name: "question_answer")
  List<dynamic>? questionAnswer;

  UserAnswerEntity({
    this.status,
    this.totalMark,
    this.fullMark,
    this.questionAnswer,
  });
}