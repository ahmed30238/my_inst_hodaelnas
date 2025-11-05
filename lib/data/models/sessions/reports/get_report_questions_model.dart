import 'package:eazifly/domain/entities/get_report_questions_entities.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../general_models/pagination_model.dart';

part 'get_report_questions_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetReportQuestionsModel extends GetReportQuestionsEntity {
  GetReportQuestionsModel();

  factory GetReportQuestionsModel.fromJson(Map<String, dynamic> json) =>
      _$GetReportQuestionsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetReportQuestionsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ReportQuestionModel extends ReportQuestionEntity {
  ReportQuestionModel();

  factory ReportQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$ReportQuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReportQuestionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ReportOptionModel extends ReportOptionEntity {
  ReportOptionModel();

  factory ReportOptionModel.fromJson(Map<String, dynamic> json) =>
      _$ReportOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReportOptionModelToJson(this);
}
