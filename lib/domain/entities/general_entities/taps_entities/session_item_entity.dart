import 'package:eazifly/data/models/general_models/taps_models/sessions_list_model.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../data/models/general_models/status_model.dart';

int? customInt(val) => int.tryParse(val?.toString() ?? "");

class GeneralSessionItemEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "instructor")
  String? instructor;
  @JsonKey(name: "instructor_id", fromJson: customInt)
  int? instructorId;
  @JsonKey(name: "users")
  List<GeneralSessionsListUsersModel>? users;
  @JsonKey(name: "meeting_url")
  String? meetingUrl;
  @JsonKey(name: "day")
  String? day;
  @JsonKey(name: "session_date")
  DateTime? sessionDate;
  @JsonKey(name: "session_time")
  String? sessionTime;
  @JsonKey(name: "session_time_to")
  String? sessionTimeTo;
  @JsonKey(name: "session_datetime")
  DateTime? sessionDatetime;
  @JsonKey(name: "duration", fromJson: customInt)
  int? duration;
  @JsonKey(name: "student_join_time")
  DateTime? studentJoinTime;
  @JsonKey(name: "instructor_join_time")
  DateTime? instructorJoinTime;
  @JsonKey(name: "program_title")
  String? programTitle;
  @JsonKey(name: "program_id", fromJson: customInt)
  int? programId;
  @JsonKey(name: "status")
  GeneralStatusModel? status;

  GeneralSessionItemEntity({
    this.id,
    this.instructor,
    this.instructorId,
    this.users,
    this.meetingUrl,
    this.day,
    this.sessionDate,
    this.sessionTime,
    this.sessionTimeTo,
    this.sessionDatetime,
    this.duration,
    this.studentJoinTime,
    this.instructorJoinTime,
    this.programTitle,
    this.programId,
    this.status,
  });
}
