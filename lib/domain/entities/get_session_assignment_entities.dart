import 'package:eazifly/data/models/details/get_session_assignments_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetSessionAssignmentsEntities {
  @JsonKey(name: "data")
  List<GetSessionAssignmentsDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  GetSessionAssignmentsEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetSessionAssignmentsDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "text")
  String? text;
  @JsonKey(name: "deadline")
  DateTime? deadline;
  GetSessionAssignmentsDatumEntities({
    this.id,
    this.title,
    this.text,
    this.deadline,
  });
}
