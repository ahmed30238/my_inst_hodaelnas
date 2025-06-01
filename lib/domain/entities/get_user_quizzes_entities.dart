import 'package:eazifly/data/models/user/user_quizzes_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetUserQuizzesEntities {
  @JsonKey(name: "data")
  List<GetUserQuizzesDatum>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetUserQuizzesEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetUserQuizzesDatumEntities {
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
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "questions")
  List<GetUserQuizzesQuestion>? questions;
  @JsonKey(name: "user_answer")
  GetUserQuizzesUserAnswer? userAnswer;
  GetUserQuizzesDatumEntities({
    this.id,
    this.level,
    this.numberOfQuestions,
    this.programId,
    this.title,
    this.instructorId,
    this.questions,
    this.userAnswer,
  });
}

class GetUserQuizzesQuestionEntities {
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
  List<GetUserQuizzesOption>? options;
  GetUserQuizzesQuestionEntities({
    this.id,
    this.title,
    this.type,
    this.level,
    this.mark,
    this.status,
    this.options,
  });
}

class GetUserQuizzesOptionEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "option_status")
  String? optionStatus;
  GetUserQuizzesOptionEntities({
    this.id,
    this.title,
    this.optionStatus,
  });
}

class GetUserQuizzesUserAnswerEntities {
  @JsonKey(name: "total_mark")
  int? totalMark;
  @JsonKey(name: "full_mark")
  int? fullMark;
  @JsonKey(name: "question_answer")
  List<GetUserQuizzesQuestionAnswer>? questionAnswer;
  GetUserQuizzesUserAnswerEntities({
    this.totalMark,
    this.fullMark,
    this.questionAnswer,
  });
}

class GetUserQuizzesQuestionAnswerEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "mark")
  int? mark;
  @JsonKey(name: "question_id")
  int? questionId;
  @JsonKey(name: "question_option_id")
  int? questionOptionId;
  @JsonKey(name: "text")
  String? text;
  GetUserQuizzesQuestionAnswerEntities({
    this.id,
    this.mark,
    this.questionId,
    this.questionOptionId,
    this.text,
  });
}
