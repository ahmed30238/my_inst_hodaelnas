import 'package:eazifly/data/models/sessions/assignment/store_assignment.dart';
import 'package:json_annotation/json_annotation.dart';

class PostSessionAssignmentEntities {
  @JsonKey(name: "data")
  PostSessionAssignmentDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  PostSessionAssignmentEntities({
    this.data,
    this.status,
    this.message,
  });
}

class PostSessionAssignmentDataEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "text")
  String? text;
  @JsonKey(name: "deadline")
  DateTime? deadline;
  PostSessionAssignmentDataEntities({
    this.id,
    this.title,
    this.text,
    this.deadline,
  });
}
