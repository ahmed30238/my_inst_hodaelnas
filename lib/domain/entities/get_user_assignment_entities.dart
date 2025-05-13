import 'package:eazifly/data/models/sessions/assignment/get_user_assignment_folder/get_user_assignment_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetUserAssignmentEntities {
  @JsonKey(name: "data")
  List<GetUserAssignmentDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  GetUserAssignmentEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetUserAssignmentDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "text")
  String? text;
  @JsonKey(name: "deadline")
  DateTime? deadline;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "number_of_users")
  int? numberOfUsers;
  @JsonKey(name: "user_name")
  String? userName;

  GetUserAssignmentDatumEntities({
    this.id,
    this.title,
    this.text,
    this.deadline,
    this.status,
    this.numberOfUsers,
    this.userName,
  });
}
