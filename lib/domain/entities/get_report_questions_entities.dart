// show_report_questions_entity.dart

import 'package:eazifly/data/models/sessions/reports/get_report_questions_model.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../data/models/details/get_user_reports_model.dart';

class GetReportQuestionsEntity {
  @JsonKey(name: "data")
  List<ReportQuestionModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "meta")
  MetaModel? meta;
  @JsonKey(name: "links")
  LinksModel? links;


  GetReportQuestionsEntity({
    this.data,
    this.status,
    this.message,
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
  List<ReportOptionModel>? options;

  ReportQuestionEntity({
    this.id,
    this.title,
    this.type,
    this.options,
  });
}

class ReportOptionEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;

  ReportOptionEntity({
    this.id,
    this.title,
  });
}
