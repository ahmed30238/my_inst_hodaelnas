import 'package:eazifly/domain/entities/general_entities/taps_entities/report_entities.dart';
import 'package:json_annotation/json_annotation.dart';

import '../pagination_model.dart';

part 'report_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GeneralReportsModel extends GeneralReportsEntity {
  GeneralReportsModel();

  factory GeneralReportsModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralReportsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralReportsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GeneralReportItemModel extends GeneralReportItemEntity {
  GeneralReportItemModel();

  factory GeneralReportItemModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralReportItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralReportItemModelToJson(this);
}
