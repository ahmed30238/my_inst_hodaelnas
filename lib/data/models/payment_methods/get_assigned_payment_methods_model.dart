import 'package:eazifly/domain/entities/get_assigned_payment_methods_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_assigned_payment_methods_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAssignedPaymentMethodsModel extends GetAssignedPaymentMethodsEntity {
  GetAssignedPaymentMethodsModel();

  factory GetAssignedPaymentMethodsModel.fromJson(Map<String, dynamic> json) =>
      _$GetAssignedPaymentMethodsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAssignedPaymentMethodsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAssignedPaymentMethodsDatumModel
    extends GetAssignedPaymentMethodsDatumEntity {
  GetAssignedPaymentMethodsDatumModel();

  factory GetAssignedPaymentMethodsDatumModel.fromJson(
    Map<String, dynamic> json,
  ) => _$GetAssignedPaymentMethodsDatumModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAssignedPaymentMethodsDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PaymentMethodDataModel extends PaymentMethodDataEntity {
  PaymentMethodDataModel();

  factory PaymentMethodDataModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentMethodDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AccountInformationModel extends AccountInformationEntity {
  AccountInformationModel();

  factory AccountInformationModel.fromJson(Map<String, dynamic> json) =>
      _$AccountInformationModelFromJson(json);

  Map<String, dynamic> toJson() => _$AccountInformationModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PaymentMethodsInformationModel extends PaymentMethodsInformationEntity {
  PaymentMethodsInformationModel();

  factory PaymentMethodsInformationModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodsInformationModelFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentMethodsInformationModelToJson(this);
}
