import 'package:eazifly/data/models/payment_methods/assign_payment_method_model.dart';
import 'package:json_annotation/json_annotation.dart';

class AssignPaymentMethodEntities {
  @JsonKey(name: "data")
  AssignPaymentMethodDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  AssignPaymentMethodEntities({this.data, this.status, this.message});
}

class AssignPaymentMethodDataEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "payment_method_data")
  AssignPaymentMethodPaymentMethodDataModel? paymentMethodData;
  @JsonKey(name: "account_information")
  AssignPaymentMethodAccountInformationModel? accountInformation;
  AssignPaymentMethodDataEntities({
    this.id,
    this.paymentMethodData,
    this.accountInformation,
  });
}

class AssignPaymentMethodAccountInformationEntities {
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "password")
  String? password;
  @JsonKey(name: "card_number")
  String? cardNumber;
  AssignPaymentMethodAccountInformationEntities({
    this.name,
    this.password,
    this.cardNumber,
  });
}

class AssignPaymentMethodPaymentMethodDataEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "payment_methods_information")
  AssignPaymentMethodPaymentMethodsInformationModel? paymentMethodsInformation;
}

class AssignPaymentMethodPaymentMethodsInformationEntities {
  @JsonKey(name: "columns")
  List<String>? columns;
  AssignPaymentMethodPaymentMethodsInformationEntities({
    this.columns,
  });
}
