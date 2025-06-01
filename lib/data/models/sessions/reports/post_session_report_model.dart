import 'package:eazifly/domain/entities/post_sessoin_report_entities.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_session_report_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PostSessionReportModel extends PostSessionReportEntity {
  PostSessionReportModel();

  factory PostSessionReportModel.fromJson(Map<String, dynamic> json) =>
      _$PostSessionReportModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostSessionReportModelToJson(this);
}
