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
  @JsonKey(name: "users")
  GetMySessionsUsersModel? users;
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
  SessionsDatumEntities({
    this.id,
    this.instructor,
    this.users,
    this.meetingUrl,
    this.sessionDate,
    this.sessionTime,
    this.sessionDatetime,
    this.duration,
    this.program,
    this.status,
  });
}

class GetMySessionsUsersEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "user_name")
  String? userName;
  GetMySessionsUsersEntities({
    this.id,
    this.userName,
  });
}
