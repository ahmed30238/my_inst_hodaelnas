import 'package:eazifly/domain/entities/login_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'login_model.g.dart';

@JsonSerializable(explicitToJson: true)
class LoginModel extends LoginEntities {
  LoginModel({
    required super.data,
    required super.status,
    required super.message,
  });
  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class LoginDataModel extends DataEnities {
  LoginDataModel();

  factory LoginDataModel.fromJson(Map<String, dynamic> json) =>
      _$LoginDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AvailabilityTime extends AvailabilityTimeEntities {
  AvailabilityTime();

  factory AvailabilityTime.fromJson(Map<String, dynamic> json) =>
      _$AvailabilityTimeFromJson(json);

  Map<String, dynamic> toJson() => _$AvailabilityTimeToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Specialization extends SpecializationEtities {
  Specialization();

  factory Specialization.fromJson(Map<String, dynamic> json) =>
      _$SpecializationFromJson(json);

  Map<String, dynamic> toJson() => _$SpecializationToJson(this);
}
