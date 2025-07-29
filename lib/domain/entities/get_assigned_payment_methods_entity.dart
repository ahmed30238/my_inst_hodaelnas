import 'package:eazifly/data/models/payment_methods/get_assigned_payment_methods_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetAssignedPaymentMethodsEntity {
  @JsonKey(name: "data")
  List<GetAssignedPaymentMethodsDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetAssignedPaymentMethodsEntity({
    this.data,
    this.status,
    this.message,
  });
}

class GetAssignedPaymentMethodsDatumEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "payment_method_data")
  PaymentMethodDataModel? paymentMethodData;
  @JsonKey(name: "account_information")
  AccountInformationModel? accountInformation;
  @JsonKey(name: "is_favourite")
  bool? isFavourite;

  GetAssignedPaymentMethodsDatumEntity({
    this.id,
    this.paymentMethodData,
    this.accountInformation,
    this.isFavourite,
  });
}

class PaymentMethodDataEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "payment_methods_information")
  PaymentMethodsInformationModel? paymentMethodsInformation;

  PaymentMethodDataEntity({
    this.id,
    this.title,
    this.paymentMethodsInformation,
  });
}

class AccountInformationEntity {
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "password")
  String? password;
  @JsonKey(name: "card_number")
  String? cardNumber;

  AccountInformationEntity({
    this.name,
    this.password,
    this.cardNumber,
  });
}

class PaymentMethodsInformationEntity {
  @JsonKey(name: "columns")
  List<String>? columns;

  PaymentMethodsInformationEntity({
    this.columns,
  });
}
