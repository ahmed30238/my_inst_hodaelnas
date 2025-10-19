import 'package:eazifly/domain/entities/base_entity/paginated_response_entity.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../../../data/models/general_models/taps_models/assignments_model.dart';

class GeneralAssignmentsListEntity extends PaginatedResponseEntity {
  @JsonKey(name: "data")
  List<GeneralAssignmentsListDatum>? data;

  GeneralAssignmentsListEntity({
    this.data,
    super.status,
    super.message,
    super.links,
    super.meta,
  });
}

class GeneralAssignmentsListDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "text")
  String? text;
  @JsonKey(name: "deadline")
  DateTime? deadline;
  @JsonKey(name: "studen_assignment")
  List<GeneralAssignmentsListStudentAssignment>? studenAssignment;

  GeneralAssignmentsListDatumEntities({
    this.id,
    this.title,
    this.text,
    this.deadline,
    this.studenAssignment,
  });
}

class GeneralAssignmentStudentAssignmentEntity {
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

  GeneralAssignmentStudentAssignmentEntity({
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
