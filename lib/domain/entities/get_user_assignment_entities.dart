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
  @JsonKey(name: "session_assignment_id")
  int? sessionAssignmentId;
  @JsonKey(name: "user_id")
  int? userId;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "mark")
  int? mark;
  @JsonKey(name: "file_type")
  String? fileType;
  @JsonKey(name: "file")
  String? file;
  @JsonKey(name: "voice_note")
  String? voiceNote;
  @JsonKey(name: "instructor_note")
  String? instructorNote;
  @JsonKey(name: "instructor_voice_note")
  dynamic instructorVoiceNote;
  @JsonKey(name: "tenant_id")
  int? tenantId;
  @JsonKey(name: "created_at")
  dynamic createdAt;
  @JsonKey(name: "updated_at")
  DateTime? updatedAt;

  GetUserAssignmentDatumEntities({
    this.id,
    this.sessionAssignmentId,
    this.userId,
    this.status,
    this.mark,
    this.fileType,
    this.file,
    this.voiceNote,
    this.instructorNote,
    this.instructorVoiceNote,
    this.tenantId,
    this.createdAt,
    this.updatedAt,
  });
}
