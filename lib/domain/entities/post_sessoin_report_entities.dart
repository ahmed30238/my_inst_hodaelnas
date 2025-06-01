import 'package:json_annotation/json_annotation.dart';

class PostSessionReportEntity {
  @JsonKey(name: "data")
  dynamic data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  PostSessionReportEntity({
    this.data,
    this.status,
    this.message,
  });
}
