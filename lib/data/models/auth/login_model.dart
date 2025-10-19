import 'package:eazifly/domain/entities/login_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'login_model.g.dart';

@JsonSerializable(explicitToJson: true)
class LoginModel extends LoginEntities {
  LoginModel();
  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class LoginDataModel extends DataEntities {
  LoginDataModel();

  factory LoginDataModel.fromJson(Map<String, dynamic> json) =>
      _$LoginDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$LoginDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Specialization extends SpecializationEntities {
  Specialization();

  factory Specialization.fromJson(Map<String, dynamic> json) =>
      _$SpecializationFromJson(json);

  Map<String, dynamic> toJson() => _$SpecializationToJson(this);
}

@JsonSerializable(explicitToJson: true)
class HostLinksModel extends HostLinksEntities {
  HostLinksModel();

  factory HostLinksModel.fromJson(Map<String, dynamic> json) =>
      _$HostLinksModelFromJson(json);

  Map<String, dynamic> toJson() => _$HostLinksModelToJson(this);
}
