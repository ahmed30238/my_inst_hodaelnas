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
class Data extends DataEnities {
  Data({
    required super.id,
    required super.nameEn,
    required super.nameAr,
    required super.phone,
    required super.whatsApp,
    required super.address,
    required super.age,
    required super.gender,
    required super.canApproveQuestion,
    required super.image,
    required super.availabilityTime,
    required super.specializations,
    required super.token,
  });

  factory Data.fromJson(Map<String, dynamic> json) => _$DataFromJson(json);

  Map<String, dynamic> toJson() => _$DataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AvailabilityTime extends AvailabilityTimeEntities {
  AvailabilityTime({
    required super.id,
    required super.day,
    required super.startTime,
    required super.endTime,
  });

  factory AvailabilityTime.fromJson(Map<String, dynamic> json) =>
      _$AvailabilityTimeFromJson(json);

  Map<String, dynamic> toJson() => _$AvailabilityTimeToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Specialization extends SpecializationEtities{
  Specialization();

  factory Specialization.fromJson(Map<String, dynamic> json) =>
      _$SpecializationFromJson(json);

  Map<String, dynamic> toJson() => _$SpecializationToJson(this);
}
