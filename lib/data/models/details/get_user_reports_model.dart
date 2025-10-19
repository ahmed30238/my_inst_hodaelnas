import 'package:eazifly/domain/entities/get_home_quizzes_entities.dart';
import 'package:eazifly/domain/entities/get_user_reports_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_user_reports_model.g.dart';


@JsonSerializable(explicitToJson: true)
class GetReportsTapsModel extends GetReportsTapsEntity {
  GetReportsTapsModel();

  factory GetReportsTapsModel.fromJson(Map<String, dynamic> json) =>
      _$GetReportsTapsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetReportsTapsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetReportsTapsDatumModel extends GetReportsTapsDatumEntity {
  GetReportsTapsDatumModel();

  factory GetReportsTapsDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetReportsTapsDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetReportsTapsDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class MetaModel extends MetaEntity {
  MetaModel();

  factory MetaModel.fromJson(Map<String, dynamic> json) =>
      _$MetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$MetaModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class LinksModel extends LinksEntity {
  LinksModel();

  factory LinksModel.fromJson(Map<String, dynamic> json) =>
      _$LinksModelFromJson(json);

  Map<String, dynamic> toJson() => _$LinksModelToJson(this);
}
