// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:json_annotation/json_annotation.dart';

import 'package:eazifly/data/models/home/get_my_sessions_model/get_my_sessions_model.dart';

class GetMySessionsEntities {
  @JsonKey(name: "data")
  List<SessionsDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  GetMySessionsEntities({
    this.data,
    this.status,
    this.message,
  });
}

class SessionsDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "instructor")
  String? instructor;
  @JsonKey(name: "user")
  String? user;
  @JsonKey(name: "meeting_url")
  String? meetingUrl;
  @JsonKey(name: "session_date")
  DateTime? sessionDate;
  @JsonKey(name: "session_time")
  String? sessionTime;
  @JsonKey(name: "session_datetime")
  DateTime? sessionDatetime;
  @JsonKey(name: "duration")
  String? duration;
  @JsonKey(name: "program")
  String? program;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "session_assignments")
  List<GetMySessionSessionAssignmentModel>? sessionAssignments;
  SessionsDatumEntities({
    this.id,
    this.instructor,
    this.user,
    this.meetingUrl,
    this.sessionDate,
    this.sessionTime,
    this.sessionDatetime,
    this.duration,
    this.program,
    this.status,
    this.sessionAssignments,
  });
}

class GetMySessionSessionAssignmentEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "text")
  String? text;
  @JsonKey(name: "deadline")
  DateTime? deadline;
  @JsonKey(name: "studen_assignment")
  List<GetMySessionsStudenAssignmentModel>? studenAssignment;
  GetMySessionSessionAssignmentEntities({
    this.id,
    this.title,
    this.text,
    this.deadline,
    this.studenAssignment,
  });
}

class GetMySessionsStudenAssignmentEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "mark")
  String? mark;
  @JsonKey(name: "user_id")
  String? userId;
  @JsonKey(name: "file_type")
  String? fileType;
  @JsonKey(name: "file")
  String? file;
  @JsonKey(name: "voice_note")
  String? voiceNote;
  @JsonKey(name: "instructor_note")
  dynamic instructorNote;
  @JsonKey(name: "instructor_voice_note")
  dynamic instructorVoiceNote;
  GetMySessionsStudenAssignmentEntities({
    this.id,
    this.status,
    this.mark,
    this.userId,
    this.fileType,
    this.file,
    this.voiceNote,
    this.instructorNote,
    this.instructorVoiceNote,
  });
}
