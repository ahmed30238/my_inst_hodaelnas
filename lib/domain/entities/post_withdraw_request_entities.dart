import 'package:eazifly/data/models/balance/post_withdraw_request_model.dart';
import 'package:json_annotation/json_annotation.dart';

class PostWithdrawRequestEntities {
  @JsonKey(name: "data")
  PostWithdrawRequestDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  PostWithdrawRequestEntities({this.data, this.status, this.message});
}

class PostWithdrawRequestDataEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "amount")
  int? amount;
  @JsonKey(name: "instructor")
  String? instructor;
  @JsonKey(name: "instructor_payment_method_")
  String? instructorPaymentMethod;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "note")
  String? note;
  PostWithdrawRequestDataEntities({
    this.id,
    this.amount,
    this.instructor,
    this.instructorPaymentMethod,
    this.status,
    this.note,
  });
}
