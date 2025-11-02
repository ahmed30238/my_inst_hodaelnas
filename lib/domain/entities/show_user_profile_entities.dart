import 'package:eazifly/data/models/home/show_user_profile_model/show_user_profile_model.dart';
import 'package:json_annotation/json_annotation.dart';

import 'general_entities/taps_entities/session_item_entity.dart';

class ShowUserProfileEntities {
  @JsonKey(name: "data")
  UserProfileDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  ShowUserProfileEntities({
    this.data,
    this.status,
    this.message,
  });
}

class UserProfileDataEntities {
  @JsonKey(name: "user")
  UserModel? user;
  @JsonKey(name: "user_reports")
  List<ShowUserProfileUserReportModel>? userReports;
  @JsonKey(name: "renew_date")
  DateTime? renewDate;
  UserProfileDataEntities({
    this.user,
    this.renewDate,
    this.userReports,
  });
}

class UserEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "first_name")
  String? firstName;
  @JsonKey(name: "last_name")
  String? lastName;
  @JsonKey(name: "user_name")
  String? userName;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "phone")
  String? phone;
  @JsonKey(name: "whats_app")
  String? whatsApp;
  @JsonKey(name: "image")
  String? image;
  @JsonKey(name: "gender")
  String? gender;
  @JsonKey(name: "parent_name")
  String? parentName;
  @JsonKey(name: "user_coupon")
  String? userCoupon;
  @JsonKey(name: "bonus",fromJson: customInt)
  int? bonus;
  @JsonKey(name: "age",fromJson: customInt)
  int? age;
  @JsonKey(name: "feedback")
  List<FeedbackModel>? feedback;
  @JsonKey(name: "token")
  String? token;
  @JsonKey(name: "fcm_token")
  String? fcmToken;

  UserEntities({
    this.id,
    this.firstName,
    this.lastName,
    this.userName,
    this.email,
    this.phone,
    this.whatsApp,
    this.image,
    this.gender,
    this.parentName,
    this.userCoupon,
    this.bonus,
    this.age,
    this.feedback,
    this.token,
    this.fcmToken,
  });
}

class FeedbackEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "instructor")
  String? instructor;
  @JsonKey(name: "user")
  String? user;
  @JsonKey(name: "feedback")
  String? feedback;
  @JsonKey(name: "date")
  DateTime? date;
  @JsonKey(name: "is_read")
  bool? isRead;
  FeedbackEntities({
    this.id,
    this.instructor,
    this.user,
    this.feedback,
    this.date,
    this.isRead,
  });
}

class ShowUserProfileUserReportEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "report_maker_type")
  String? reportMakerType;
  @JsonKey(name: "report_maker_name")
  String? reportMakerName;
  @JsonKey(name: "report_for_type")
  String? reportForType;
  @JsonKey(name: "report_for_name")
  String? reportForName;
  @JsonKey(name: "program")
  String? program;
  @JsonKey(name: "report_question")
  String? reportQuestion;
  @JsonKey(name: "report_question_answer")
  String? reportQuestionAnswer;
  ShowUserProfileUserReportEntities({
    this.id,
    this.reportMakerType,
    this.reportMakerName,
    this.reportForType,
    this.reportForName,
    this.program,
    this.reportQuestion,
    this.reportQuestionAnswer,
  });
}
