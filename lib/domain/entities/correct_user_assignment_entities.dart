import 'package:json_annotation/json_annotation.dart';

class CorrectUserAssignmentEntities {
  @JsonKey(name: "data")
  dynamic data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  CorrectUserAssignmentEntities({
    this.data,
    this.status,
    this.message,
  });
}
