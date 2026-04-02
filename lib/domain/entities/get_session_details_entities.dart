import 'package:eazifly/data/models/details/get_session_details_model.dart';
import 'package:eazifly/data/models/general_models/status_model.dart';
import 'package:json_annotation/json_annotation.dart';

import 'general_entities/taps_entities/session_item_entity.dart';

class GetSessionDetailsEntities {
  @JsonKey(name: "data")
  GetSessionDetailsDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetSessionDetailsEntities({this.data, this.status, this.message});
}

class SessionsDetailsDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "instructor")
  String? instructor;
  @JsonKey(name: "users")
  List<GetSessionDetailsUserModel>? users;
  @JsonKey(name: "meeting_url")
  String? meetingUrl;
  @JsonKey(name: "host")
  String? host;
  @JsonKey(name: "session_date")
  DateTime? sessionDate;
  @JsonKey(name: "session_time")
  String? sessionTime;
  @JsonKey(name: "session_datetime")
  DateTime? sessionDatetime;
  @JsonKey(name: "duration", fromJson: customInt)
  int? duration;
  @JsonKey(name: "program_title")
  String? programTitle;
  @JsonKey(name: "program_id", fromJson: customInt)
  int? programId;
  @JsonKey(name: "status")
  GeneralStatusModel? status;

  SessionsDetailsDatumEntities({
    this.id,
    this.instructor,
    this.users,
    this.meetingUrl,
    this.host,
    this.sessionDate,
    this.sessionTime,
    this.sessionDatetime,
    this.duration,
    this.programTitle,
    this.programId,
    this.status,
  });
}

class GetSessionDetailsUsersEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "user_name")
  String? userName;
  @JsonKey(name: "user_image")
  String? userImage;
  @JsonKey(name: "user_subscription_id")
  int? userSubscriptionId;

  GetSessionDetailsUsersEntities({
    this.id,
    this.userName,
    this.userImage,
    this.userSubscriptionId,
  });
}
