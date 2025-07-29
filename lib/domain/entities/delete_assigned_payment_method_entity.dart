import 'package:json_annotation/json_annotation.dart';

class DeleteAssignedPaymentMethodEntity {
  @JsonKey(name: "data")
  dynamic data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  DeleteAssignedPaymentMethodEntity({
    this.data,
    this.status,
    this.message,
  });
}
