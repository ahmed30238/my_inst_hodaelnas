import 'package:eazifly/data/models/user/user_quizzes_model.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../data/models/details/get_user_reports_model.dart';

class GetQuizzesTapsEntity {
  @JsonKey(name: "data")
  List<GetQuizzesTapsDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "meta")
  MetaModel? meta;
  @JsonKey(name: "links")
  LinksModel? links;

  GetQuizzesTapsEntity({
    this.data,
    this.status,
    this.message,
    this.links,
    this.meta,
  });
}

class GetQuizzesTapsDatumEntity {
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
  List<GetQuizzesTapsQuestionModel>? questions;
  @JsonKey(name: "user_answer")
  GetQuizzesTapsUserAnswerModel? userAnswer;
  @JsonKey(name: "deadline")
  DateTime? deadline;

  GetQuizzesTapsDatumEntity({
    this.id,
    this.level,
    this.title,
    this.numberOfQuestions,
    this.createdAt,
    this.programId,
    this.instructorId,
    this.questions,
    this.userAnswer,
    this.deadline,
  });
}

class GetQuizzesTapsQuestionEntity {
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
  List<GetQuizzesTapsOptionModel>? options;

  GetQuizzesTapsQuestionEntity({
    this.id,
    this.title,
    this.type,
    this.level,
    this.mark,
    this.status,
    this.options,
  });
}

class GetQuizzesTapsOptionEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "option_status")
  String? optionStatus;

  GetQuizzesTapsOptionEntity({
    this.id,
    this.title,
    this.optionStatus,
  });
}

class GetQuizzesTapsUserAnswerEntity {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "total_mark")
  String? totalMark;
  @JsonKey(name: "full_mark")
  String? fullMark;
  @JsonKey(name: "question_answer")
  List<dynamic>? questionAnswer;

  GetQuizzesTapsUserAnswerEntity({
    this.status,
    this.totalMark,
    this.fullMark,
    this.questionAnswer,
  });
}