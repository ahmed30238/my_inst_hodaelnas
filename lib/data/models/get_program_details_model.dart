import 'package:eazifly/domain/entities/get_program_details_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_program_details_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsModel extends GetProgramDetailsEntities {
  GetProgramDetailsModel();

  factory GetProgramDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramDetailsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsDataModel extends GetProgramDetailsDataEntities {
  GetProgramDetailsDataModel();

  factory GetProgramDetailsDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramDetailsDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramDetailsDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsUserModel extends GetProgramDetailsUserEntities {
  GetProgramDetailsUserModel();

  factory GetProgramDetailsUserModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramDetailsUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramDetailsUserModelToJson(this);
}
