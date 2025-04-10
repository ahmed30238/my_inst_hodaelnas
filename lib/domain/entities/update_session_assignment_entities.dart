// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:eazifly/data/models/sessions/assignment/update_assignment.dart';
import 'package:json_annotation/json_annotation.dart';

class UpdateSessionAssignmentEntities {
  @JsonKey(name: "data")
  UpdateSessionAssignmentDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  UpdateSessionAssignmentEntities({
    this.data,
    this.status,
    this.message,
  });
}

class UpdateSessionAssignmentDataEntities {
  @JsonKey(name: "id")
  final int? id;
  @JsonKey(name: "title")
  final String? title;
  @JsonKey(name: "text")
  final String? text;
  @JsonKey(name: "deadline")
  final DateTime? deadline;
  const UpdateSessionAssignmentDataEntities({
    this.id,
    this.title,
    this.text,
    this.deadline,
  });
}
