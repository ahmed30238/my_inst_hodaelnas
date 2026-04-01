import 'package:eazifly/data/models/general_models/status_model.dart';
import 'package:eazifly/data/models/general_models/student_model.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../data/models/home/get_my_students_model/get_my_students_model.dart';
import '../../../data/models/home/show_user_profile_model/show_user_profile_model.dart';
import '../get_session_content_using_session_id_entity.dart';

class GeneralStudentEntity {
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
  @JsonKey(name: "parent_id", fromJson: customInt)
  int? parentId;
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
  @JsonKey(name: "childrens")
  List<GeneralStudentModel>? childrens;
  @JsonKey(name: "age", fromJson: customInt)
  int? age;
  @JsonKey(name: "token")
  String? token;
  @JsonKey(name: "is_guest")
  bool? isGuest;
  @JsonKey(name: "fcm_token")
  String? fcmToken;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "last_active_at")
  DateTime? lastActiveAt;
  @JsonKey(name: "renew_data")
  DateTime? renewData;
  @JsonKey(name: "status_label")
  GeneralStatusModel? statusLabel;
  @JsonKey(name: "programs")
  List<ProgramElementModel>? programs;
  @JsonKey(name: "chat_id")
  int? chatId;
  @JsonKey(name: "user_subscriptions")
  List<UserSubscriptionModel>? userSubscriptions;

  GeneralStudentEntity({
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
    this.childrens,
    this.age,
    this.token,
    this.isGuest,
    this.fcmToken,
    this.createdAt,
    this.lastActiveAt,
    this.renewData,
    this.statusLabel,
    this.programs,
    this.chatId,
    this.userSubscriptions,
  });
}