import 'package:json_annotation/json_annotation.dart';

class AssignFavouritePaymentMethodEntity {
  @JsonKey(name: "data")
  dynamic data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  AssignFavouritePaymentMethodEntity({
    this.data,
    this.status,
    this.message,
  });
}
