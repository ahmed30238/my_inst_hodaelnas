import 'package:json_annotation/json_annotation.dart';

class DestroyAvailabilityTimeEntities {
  @JsonKey(name: "data")
  dynamic data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  DestroyAvailabilityTimeEntities({
    this.data,
    this.status,
    this.message,
  });
}
