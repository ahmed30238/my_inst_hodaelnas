import 'package:json_annotation/json_annotation.dart';

class PostCancelSessionEntities {
  @JsonKey(name: "data")
  dynamic data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  PostCancelSessionEntities({
    this.data,
    this.status,
    this.message,
  });
}
