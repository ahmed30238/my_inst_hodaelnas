import 'package:json_annotation/json_annotation.dart';
import '../../data/models/home/show_user_profile_model/show_user_profile_model.dart';

int? customInt(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is String) return int.tryParse(value);
  return null;
}

class ShowUserProfileEntities {
  @JsonKey(name: "data")
  UserProfileDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  ShowUserProfileEntities({this.data, this.status, this.message});
}

class UserProfileDataEntities {
  @JsonKey(name: "user")
  UserModel? user;
  @JsonKey(name: "user_reports")
  List<ShowUserProfileUserReportModel>? userReports;
  @JsonKey(name: "renew_date")
  String? renewDate;
  UserProfileDataEntities({this.user, this.renewDate, this.userReports});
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
  @JsonKey(name: "parent_id")
  String? parentId;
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
  @JsonKey(name: "bonus", fromJson: customInt)
  int? bonus;
  @JsonKey(name: "age", fromJson: customInt)
  int? age;
  @JsonKey(name: "token")
  String? token;
  @JsonKey(name: "is_guest")
  dynamic isGuest;
  @JsonKey(name: "fcm_token")
  String? fcmToken;
  @JsonKey(name: "created_at")
  String? createdAt;
  @JsonKey(name: "last_active_at")
  String? lastActiveAt;
  @JsonKey(name: "renew_data")
  String? renewData;
  @JsonKey(name: "expire_date")
  String? expireDate;
  @JsonKey(name: "show")
  String? show;
  @JsonKey(name: "chat_id")
  dynamic chatId;
  @JsonKey(name: "user_subscriptions")
  List<UserSubscriptionModel>? userSubscriptions;
  @JsonKey(name: "childrens")
  List<dynamic>? childrens;
  @JsonKey(name: "instructor_assiigned_data")
  InstructorAssignedModel? instructorAssignedData;
  @JsonKey(name: "status_label")
  StatusLabelModel? statusLabel;
  @JsonKey(name: "programs")
  List<UserProgramModel>? programs;
  @JsonKey(name: "programs_subscriptions")
  List<dynamic>? programsSubscriptions;
  @JsonKey(name: "next_session")
  NextSessionModel? nextSession;
  @JsonKey(name: "feedback")
  List<FeedbackModel>? feedback;

  UserEntities({
    this.id,
    this.firstName,
    this.lastName,
    this.userName,
    this.email,
    this.parentId,
    this.phone,
    this.whatsApp,
    this.image,
    this.gender,
    this.parentName,
    this.userCoupon,
    this.bonus,
    this.age,
    this.token,
    this.isGuest,
    this.fcmToken,
    this.createdAt,
    this.lastActiveAt,
    this.renewData,
    this.expireDate,
    this.show,
    this.chatId,
    this.userSubscriptions,
    this.childrens,
    this.instructorAssignedData,
    this.statusLabel,
    this.programs,
    this.programsSubscriptions,
    this.nextSession,
    this.feedback,
  });
}

class UserSubscriptionEntities {
  @JsonKey(name: "user_subscription_id")
  int? userSubscriptionId;
  @JsonKey(name: "user_subscription_status")
  String? userSubscriptionStatus;
  @JsonKey(name: "subscription_id")
  int? subscriptionId;
  @JsonKey(name: "subscription_status")
  String? subscriptionStatus;

  UserSubscriptionEntities({
    this.userSubscriptionId,
    this.userSubscriptionStatus,
    this.subscriptionId,
    this.subscriptionStatus,
  });
}

class InstructorAssignedEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "phone")
  String? phone;
  @JsonKey(name: "image")
  String? image;

  InstructorAssignedEntities({
    this.id,
    this.name,
    this.phone,
    this.image,
  });
}

class StatusLabelEntities {
  @JsonKey(name: "label")
  String? label;
  @JsonKey(name: "color")
  String? color;
  @JsonKey(name: "key")
  String? key;

  StatusLabelEntities({
    this.label,
    this.color,
    this.key,
  });
}

class UserProgramEntities {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "image")
  String? image;

  UserProgramEntities({
    this.title,
    this.image,
  });
}

class NextSessionEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "instructor_id")
  String? instructorId;
  @JsonKey(name: "session_datetime")
  String? sessionDatetime;
  @JsonKey(name: "duration")
  String? duration;
  @JsonKey(name: "meeting_url")
  String? meetingUrl;

  NextSessionEntities({
    this.id,
    this.instructorId,
    this.sessionDatetime,
    this.duration,
    this.meetingUrl,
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