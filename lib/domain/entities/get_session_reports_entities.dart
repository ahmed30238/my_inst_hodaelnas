import 'package:eazifly/data/models/details/get_session_reports_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetSessionReportsEntity {
  @JsonKey(name: "data")
  List<SessionReportModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetSessionReportsEntity({
    this.data,
    this.status,
    this.message,
  });
}

class SessionReportEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "report_maker_type")
  String? reportMakerType;
  @JsonKey(name: "report_maker_name")
  String? reportMakerName;
  @JsonKey(name: "report_for_type")
  String? reportForType;
  @JsonKey(name: "report_for_name")
  String? reportForName;
  @JsonKey(name: "program")
  String? program;
  @JsonKey(name: "report_question")
  String? reportQuestion;
  @JsonKey(name: "report_question_answer")
  String? reportQuestionAnswer;
  @JsonKey(name: "note")
  String? note;

  SessionReportEntity({
    this.id,
    this.reportMakerType,
    this.reportMakerName,
    this.reportForType,
    this.reportForName,
    this.program,
    this.reportQuestion,
    this.reportQuestionAnswer,
    this.note,
  });
}
