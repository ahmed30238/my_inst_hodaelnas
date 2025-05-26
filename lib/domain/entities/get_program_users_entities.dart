import 'package:eazifly/data/models/details/get_program_users_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetProgramUsersEntities {
  @JsonKey(name: "data")
  List<GetProgramUsersDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
}

class GetProgramUsersDatumEntities {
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
  dynamic parentName;
  @JsonKey(name: "user_coupon")
  String? userCoupon;
  @JsonKey(name: "bonus")
  String? bonus;
  @JsonKey(name: "age")
  String? age;
  @JsonKey(name: "token")
  dynamic token;
  @JsonKey(name: "fcm_token")
  dynamic fcmToken;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "last_active_at")
  dynamic lastActiveAt;
  @JsonKey(name: "renew_data")
  dynamic renewData;
  @JsonKey(name: "status_label")
  GetProgramUsersStatusLabelModel? statusLabel;
  @JsonKey(name: "programs")
  List<GetProgramUsersProgramModel>? programs;
  @JsonKey(name: "chat_id")
  int? chatId;
  GetProgramUsersDatumEntities({
    this.id,
    this.firstName,
    this.lastName,
    this.userName,
    this.email,
    this.phone,
    this.whatsApp,
    this.image,
  });
}

class GetProgramUsersProgramEntities {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "image")
  dynamic image;
  GetProgramUsersProgramEntities({
    this.title,
    this.image,
  });
}
class GetProgramUsersStatusLabelEntities {
  @JsonKey(name: "label")
  String? label;
  @JsonKey(name: "color")
  String? color;
  GetProgramUsersStatusLabelEntities({
    this.label,
    this.color,
  });
  
}