import 'package:eazifly/data/models/sessions/assignment/show_session_assignment.dart';
import 'package:json_annotation/json_annotation.dart';

class GetSessionAssignmentEntities {
  @JsonKey(name: "data")
  GetSessionAssignmentDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  GetSessionAssignmentEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetSessionAssignmentDataEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "text")
  String? text;
  @JsonKey(name: "deadline")
  DateTime? deadline;
  GetSessionAssignmentDataEntities({
    this.id,
    this.title,
    this.text,
    this.deadline,
  });
}
