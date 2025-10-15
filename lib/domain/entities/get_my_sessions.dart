// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:eazifly/data/models/details/get_user_reports_model.dart';
import 'package:json_annotation/json_annotation.dart';

import 'package:eazifly/data/models/home/get_my_sessions_model/get_my_sessions_model.dart';

class GetMySessionsEntity {
  @JsonKey(name: "data")
  List<GetMySessionsSessionsDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "meta")
  MetaModel? meta;
  @JsonKey(name: "links")
  LinksModel? links;

  GetMySessionsEntity({
    this.data,
    this.status,
    this.message,
    this.meta,
    this.links,
  });
}

class GetMySessionsSessionsDatum {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "instructor")
  String? instructor;
  @JsonKey(name: "instructor_id")
  String? instructorId;
  @JsonKey(name: "users")
  List<GetMySessionsUsersModel>? users;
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
  @JsonKey(name: "duration")
  String? duration;
  @JsonKey(name: "student_join_time")
  DateTime? studentJoinTime;
  @JsonKey(name: "instructor_join_time")
  DateTime? instructorJoinTime;
  @JsonKey(name: "program_title")
  String? programTitle;
  @JsonKey(name: "program_id")
  String? programId;
  @JsonKey(name: "status")
  GetMySessionsStatusModel? status;

  GetMySessionsSessionsDatum({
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

class GeneralStatusEntity {
  @JsonKey(name: "label")
  String? label;
  @JsonKey(name: "color")
  String? color;
  @JsonKey(name: "key")
  String? key;

  GeneralStatusEntity({this.label, this.color, this.key});
}

class GetMySessionsUsers {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "user_name")
  String? userName;
  @JsonKey(name: "user_image")
  String? userImage;

  GetMySessionsUsers({this.id, this.userName, this.userImage});
}
