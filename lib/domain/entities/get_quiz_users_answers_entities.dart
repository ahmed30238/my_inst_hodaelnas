import 'package:eazifly/data/models/quiz/get_quiz_users_answers_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetQuizUsersAnswersEntity {
  @JsonKey(name: "data")
  List<GetQuizUsersAnswersDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetQuizUsersAnswersEntity({
    this.data,
    this.status,
    this.message,
  });
}

class GetQuizUsersAnswersDatumEntity {
  @JsonKey(name: "quiz_id")
  int? quizId;
  @JsonKey(name: "title")
  dynamic title;
  @JsonKey(name: "level")
  String? level;
  @JsonKey(name: "number_of_questions")
  String? numberOfQuestions;
  @JsonKey(name: "program_id")
  int? programId;
  @JsonKey(name: "instructor_id")
  int? instructorId;
  @JsonKey(name: "questions")
  List<GetQuizUsersAnswersQuestionModel>? questions;
  @JsonKey(name: "answers")
  List<GetQuizUsersAnswersAnswerModel>? answers;
  @JsonKey(name: "user")
  GetQuizUsersAnswersUserModel? user;

  GetQuizUsersAnswersDatumEntity({
    this.quizId,
    this.title,
    this.level,
    this.numberOfQuestions,
    this.programId,
    this.instructorId,
    this.questions,
    this.answers,
    this.user,
  });
}

class GetQuizUsersAnswersAnswerEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "mark")
  String? mark;
  @JsonKey(name: "question_id")
  String? questionId;
  @JsonKey(name: "question_option_id")
  String? questionOptionId;
  @JsonKey(name: "answer")
  dynamic answer;

  GetQuizUsersAnswersAnswerEntity({
    this.id,
    this.mark,
    this.questionId,
    this.questionOptionId,
    this.answer,
  });
}

class GetQuizUsersAnswersQuestionEntity {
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
  List<GetQuizUsersAnswersOptionModel>? options;

  GetQuizUsersAnswersQuestionEntity({
    this.id,
    this.title,
    this.type,
    this.level,
    this.mark,
    this.status,
    this.options,
  });
}

class GetQuizUsersAnswersOptionEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "option_status")
  String? optionStatus;

  GetQuizUsersAnswersOptionEntity({
    this.id,
    this.title,
    this.optionStatus,
  });
}

class GetQuizUsersAnswersUserEntity {
  @JsonKey(name: "user_id")
  String? userId;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "image")
  String? image;

  GetQuizUsersAnswersUserEntity({
    this.userId,
    this.name,
    this.image,
  });
}
