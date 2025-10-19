import 'package:json_annotation/json_annotation.dart';

import '../../data/models/show_report_questions_model.dart';

class ShowReportQuestionsEntity {
  @JsonKey(name: "data")
  List<ShowReportQuestionsDatumModel>? data;

  @JsonKey(name: "status")
  int? status;

  @JsonKey(name: "message")
  String? message;

  ShowReportQuestionsEntity({this.data, this.status, this.message});
}

class ShowReportQuestionsDatumEntity {
  @JsonKey(name: "id")
  int? id;

  @JsonKey(name: "program")
  String? program;

  @JsonKey(name: "report_question")
  ReportQuestionModel? reportQuestion;

  @JsonKey(name: "report_question_answer_id")
  String? reportQuestionAnswerId;

  @JsonKey(name: "answer")
  String? answer;

  @JsonKey(name: "note")
  String? note;

  ShowReportQuestionsDatumEntity({
    this.id,
    this.program,
    this.reportQuestion,
    this.reportQuestionAnswerId,
    this.answer,
    this.note,
  });
}

class ReportQuestionEntity {
  @JsonKey(name: "id")
  int? id;

  @JsonKey(name: "title")
  String? title;

  @JsonKey(name: "type")
  String? type;

  @JsonKey(name: "options")
  List<ShowReportQuestionsOptionModel>? options;

  ReportQuestionEntity({this.id, this.title, this.type, this.options});
}

class ShowReportQuestionsOptionEntity {
  @JsonKey(name: "id")
  int? id;

  @JsonKey(name: "title")
  String? title;

  ShowReportQuestionsOptionEntity({this.id, this.title});
}
