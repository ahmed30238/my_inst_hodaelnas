import 'package:eazifly/data/models/details/get_user_reports_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetUserReportsEntity {
  @JsonKey(name: "data")
  List<GetUserReportsDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "meta")
  MetaModel? meta;
  @JsonKey(name: "links")
  LinksModel? links;

  GetUserReportsEntity({
    this.data,
    this.status,
    this.message,
    this.meta,
    this.links,
  });
}

class GetUserReportsDatumEntity {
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
  dynamic reportQuestion;
  @JsonKey(name: "report_question_answer")
  String? reportQuestionAnswer;
  @JsonKey(name: "note")
  String? note;

  GetUserReportsDatumEntity({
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

// class MetaEntity {
//   @JsonKey(name: "current_page")
//   int? currentPage;
//   @JsonKey(name: "last_page")
//   int? lastPage;
//   @JsonKey(name: "per_page")
//   int? perPage;
//   @JsonKey(name: "total")
//   int? total;

//   MetaEntity({
//     this.currentPage,
//     this.lastPage,
//     this.perPage,
//     this.total,
//   });
// }

// class LinksEntity {
//   LinksEntity();
// }
