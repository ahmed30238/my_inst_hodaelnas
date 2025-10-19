import 'package:eazifly/data/models/sessions/reports/get_report_questions_model.dart';
import 'package:eazifly/domain/entities/base_entity/paginated_response_entity.dart';
import 'package:json_annotation/json_annotation.dart';


class GetReportQuestionsEntity extends PaginatedResponseEntity {
  @JsonKey(name: "data")
  List<ReportQuestionModel>? data;

  GetReportQuestionsEntity({
    this.data,
    super.status,
    super.message,
    super.meta,
    super.links,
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

  ReportQuestionEntity({this.id, this.title, this.type, this.options});
}

class ReportOptionEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;

  ReportOptionEntity({this.id, this.title});
}
