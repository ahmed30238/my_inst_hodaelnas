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
class GetProgramDetailsInstructorModel
    extends GetProgramDetailsInstructorEntities {
  GetProgramDetailsInstructorModel();

  factory GetProgramDetailsInstructorModel.fromJson(
          Map<String, dynamic> json) =>
      _$GetProgramDetailsInstructorModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetProgramDetailsInstructorModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsAvailabilityTimeModel
    extends GetProgramDetailsAvailabilityTimeEntities {
  GetProgramDetailsAvailabilityTimeModel();

  factory GetProgramDetailsAvailabilityTimeModel.fromJson(
          Map<String, dynamic> json) =>
      _$GetProgramDetailsAvailabilityTimeModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetProgramDetailsAvailabilityTimeModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsSpecializationModel
    extends GetProgramDetailsSpecializationEntities {
  GetProgramDetailsSpecializationModel();

  factory GetProgramDetailsSpecializationModel.fromJson(
          Map<String, dynamic> json) =>
      _$GetProgramDetailsSpecializationModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetProgramDetailsSpecializationModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsPaymentMethodModel
    extends GetProgramDetailsPaymentMethodEntities {
  GetProgramDetailsPaymentMethodModel();

  factory GetProgramDetailsPaymentMethodModel.fromJson(
          Map<String, dynamic> json) =>
      _$GetProgramDetailsPaymentMethodModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetProgramDetailsPaymentMethodModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDetailsQuizModel extends GetProgramDetailsQuizEntities {
  GetProgramDetailsQuizModel();

  factory GetProgramDetailsQuizModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramDetailsQuizModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramDetailsQuizModelToJson(this);
}
