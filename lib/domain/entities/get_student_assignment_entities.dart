import 'package:eazifly/data/models/user/get_student_assignment_model.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../data/models/details/get_user_reports_model.dart';

class GetAssignmentsTapsEntity {
  @JsonKey(name: "data")
  List<GetAssignmentsTapsDatum>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "meta")
  MetaModel? meta;
  @JsonKey(name: "links")
  LinksModel? links;

  GetAssignmentsTapsEntity({
    this.data,
    this.status,
    this.message,
    this.meta,
    this.links,
  });
}

class GetStudentAssignmentDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "text")
  String? text;
  @JsonKey(name: "deadline")
  DateTime? deadline;
  @JsonKey(name: "studen_assignment")
  List<GetAssignmentsTapsStudenAssignment>? studenAssignment;

  GetStudentAssignmentDatumEntities({
    this.id,
    this.title,
    this.text,
    this.deadline,
    this.studenAssignment,
  });
}

class GetStudentAssignmentStudenAssignmentEntities {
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
  String? instructorNote;
  @JsonKey(name: "instructor_voice_note")
  String? instructorVoiceNote;

  GetStudentAssignmentStudenAssignmentEntities({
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
