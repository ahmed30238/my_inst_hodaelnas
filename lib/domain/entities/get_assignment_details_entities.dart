import 'package:eazifly/data/models/sessions/assignment/get_user_assignment_folder/get_assignment_details.dart';
import 'package:json_annotation/json_annotation.dart';

class GetAssignmentDetailsEntities {
  @JsonKey(name: "data")
  List<GetAssignmentDetailsDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  GetAssignmentDetailsEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetAssignmentDetailsDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "text")
  String? text;
  @JsonKey(name: "deadline")
  DateTime? deadline;
  @JsonKey(name: "user")
  String? user;
  @JsonKey(name: "user_image")
  String? userImage;
  @JsonKey(name: "mark")
  String? mark;
  @JsonKey(name: "file_type")
  String? fileType;
  @JsonKey(name: "file")
  String? file;
  @JsonKey(name: "answer")
  String? answer;
  @JsonKey(name: "voice_note")
  String? voiceNote;
  @JsonKey(name: "instructor_note")
  dynamic instructorNote;
  @JsonKey(name: "instructor_voice_note")
  dynamic instructorVoiceNote;
  @JsonKey(name: "created_at")
  dynamic createdAt;
  GetAssignmentDetailsDatumEntities({
    this.id,
    this.title,
    this.text,
    this.deadline,
    this.user,
    this.mark,
    this.fileType,
    this.file,
    this.voiceNote,
    this.instructorNote,
    this.instructorVoiceNote,
    this.createdAt,
  });
}
