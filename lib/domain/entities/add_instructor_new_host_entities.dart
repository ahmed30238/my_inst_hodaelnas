import 'package:json_annotation/json_annotation.dart';

class AddInstructorNewHostEntities {
  @JsonKey(name: "data")
  dynamic data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  AddInstructorNewHostEntities({
    this.data,
    this.status,
    this.message,
  });
}