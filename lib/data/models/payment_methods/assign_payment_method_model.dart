import 'package:eazifly/domain/entities/assign_payment_method_entities.dart';
import 'package:json_annotation/json_annotation.dart';

part 'assign_payment_method_model.g.dart';

@JsonSerializable(explicitToJson: true)
class AssignPaymentMethodModel extends AssignPaymentMethodEntities {
  AssignPaymentMethodModel();

  factory AssignPaymentMethodModel.fromJson(Map<String, dynamic> json) =>
      _$AssignPaymentMethodModelFromJson(json);

  Map<String, dynamic> toJson() => _$AssignPaymentMethodModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AssignPaymentMethodDataModel extends AssignPaymentMethodDataEntities {
  AssignPaymentMethodDataModel();

  factory AssignPaymentMethodDataModel.fromJson(Map<String, dynamic> json) =>
      _$AssignPaymentMethodDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$AssignPaymentMethodDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AssignPaymentMethodAccountInformationModel
    extends AssignPaymentMethodAccountInformationEntities {
  AssignPaymentMethodAccountInformationModel();

  factory AssignPaymentMethodAccountInformationModel.fromJson(
          Map<String, dynamic> json) =>
      _$AssignPaymentMethodAccountInformationModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AssignPaymentMethodAccountInformationModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AssignPaymentMethodPaymentMethodDataModel
    extends AssignPaymentMethodPaymentMethodDataEntities {
  AssignPaymentMethodPaymentMethodDataModel();

  factory AssignPaymentMethodPaymentMethodDataModel.fromJson(
          Map<String, dynamic> json) =>
      _$AssignPaymentMethodPaymentMethodDataModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AssignPaymentMethodPaymentMethodDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AssignPaymentMethodPaymentMethodsInformationModel extends AssignPaymentMethodPaymentMethodsInformationEntities{

  AssignPaymentMethodPaymentMethodsInformationModel();

  factory AssignPaymentMethodPaymentMethodsInformationModel.fromJson(Map<String, dynamic> json) =>
      _$AssignPaymentMethodPaymentMethodsInformationModelFromJson(json);

  Map<String, dynamic> toJson() => _$AssignPaymentMethodPaymentMethodsInformationModelToJson(this);
}
