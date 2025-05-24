import 'package:eazifly/data/models/payment_methods/get_instructor_payment_method_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetInstructorPaymentMethodEntities {
  @JsonKey(name: "data")
  List<GetInstructorPaymentMethodDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  GetInstructorPaymentMethodEntities({this.data, this.status, this.message});
}
class GetInstructorPaymentMethodDatumEntities {
    @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "payment_methods_information")
  PaymentMethodsInformationModel? paymentMethodsInformation;
}
class PaymentMethodsInformationEntities {
    @JsonKey(name: "columns")
  List<String>? columns;
  PaymentMethodsInformationEntities({this.columns});
}