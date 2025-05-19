import 'package:eazifly/data/models/balance/get_my_requests_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetMyRequestsEntities {
  @JsonKey(name: "data")
  List<GetMyRequestsDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  GetMyRequestsEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetMyRequestsDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "amount")
  String? amount;
  @JsonKey(name: "instructor")
  String? instructor;
  @JsonKey(name: "instructor_payment_method_")
  String? instructorPaymentMethod;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "note")
  String? note;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  GetMyRequestsDatumEntities({
    this.id,
    this.amount,
    this.instructor,
    this.instructorPaymentMethod,
    this.status,
    this.note,
    this.createdAt,
  });
}
