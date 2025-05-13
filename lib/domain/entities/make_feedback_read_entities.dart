import 'package:json_annotation/json_annotation.dart';

class MakeFeedbackReadEntities {
  @JsonKey(name: "data")
  dynamic data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  MakeFeedbackReadEntities({
    this.data,
    this.status,
    this.message,
  });
}
