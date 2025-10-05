import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/show_report_questions_entity.dart';
part 'show_report_questions_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ShowReportQuestionsModel extends ShowReportQuestionsEntity {
  ShowReportQuestionsModel();

  factory ShowReportQuestionsModel.fromJson(Map<String, dynamic> json) =>
      _$ShowReportQuestionsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ShowReportQuestionsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ShowReportQuestionsDatumModel extends ShowReportQuestionsDatumEntity {
  ShowReportQuestionsDatumModel();

  factory ShowReportQuestionsDatumModel.fromJson(Map<String, dynamic> json) =>
      _$ShowReportQuestionsDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$ShowReportQuestionsDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ReportQuestionModel extends ReportQuestionEntity {
  ReportQuestionModel();

  factory ReportQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$ReportQuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$ReportQuestionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ShowReportQuestionsOptionModel extends ShowReportQuestionsOptionEntity {
  ShowReportQuestionsOptionModel();

  factory ShowReportQuestionsOptionModel.fromJson(Map<String, dynamic> json) =>
      _$ShowReportQuestionsOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$ShowReportQuestionsOptionModelToJson(this);
}
