import 'package:eazifly/domain/entities/get_home_quizzes_entities.dart';
import 'package:eazifly/domain/entities/get_user_reports_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_user_reports_model.g.dart';


@JsonSerializable(explicitToJson: true)
class GetUserReportsModel extends GetUserReportsEntity {
  GetUserReportsModel();

  factory GetUserReportsModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserReportsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserReportsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetUserReportsDatumModel extends GetUserReportsDatumEntity {
  GetUserReportsDatumModel();

  factory GetUserReportsDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserReportsDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserReportsDatumModelToJson(this);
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
