import 'package:eazifly/data/models/details/get_user_reports_model.dart';
import 'package:eazifly/data/models/home/get_my_students_model/get_my_students_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetMyStudentsEntity {
  List<DatumModel>? data;
  int? status;
  String? message;
  @JsonKey(name: "meta")
  MetaModel? meta;
  @JsonKey(name: "links")
  LinksModel? links;

  GetMyStudentsEntity({this.data, this.status, this.message});
}

class DatumEntity {
  StudentModel? student;
  DatumProgramModel? program;

  DatumEntity({this.student, this.program});
}

class DatumProgramEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "label")
  String? label;
  @JsonKey(name: "description")
  String? description;
  @JsonKey(name: "duration")
  String? duration;
  @JsonKey(name: "renew")
  String? renew;
  @JsonKey(name: "session_type")
  String? sessionType;
  @JsonKey(name: "relation_type")
  String? relationType;
  @JsonKey(name: "slug")
  String? slug;
  @JsonKey(name: "goals")
  String? goals;
  @JsonKey(name: "content")
  String? content;
  @JsonKey(name: "why_us")
  String? whyUs;
  @JsonKey(name: "limit_users")
  String? limitUsers;
  @JsonKey(name: "learning_track")
  String? learningTrack;
  @JsonKey(name: "installment")
  String? installment;
  @JsonKey(name: "category")
  String? category;
  @JsonKey(name: "current_subscription")
  int? currentSubscription;
  @JsonKey(name: "image")
  String? image;
  @JsonKey(name: "next_session")
  DateTime? nextSession;
  @JsonKey(name: "program_type")
  String? programType;
  @JsonKey(name: "number_of_sessions")
  int? numberOfSessions;
  @JsonKey(name: "instructurs")
  List<InstructurModel>? instructurs;
  @JsonKey(name: "special_for")
  String? specialFor;
  @JsonKey(name: "number_of_students")
  int? numberOfStudents;
  @JsonKey(name: "price")
  String? price;
  @JsonKey(name: "currency")
  String? currency;

  DatumProgramEntity({
    this.id,
    this.title,
    this.label,
    this.description,
    this.duration,
    this.renew,
    this.sessionType,
    this.relationType,
    this.slug,
    this.goals,
    this.content,
    this.whyUs,
    this.limitUsers,
    this.learningTrack,
    this.installment,
    this.category,
    this.currentSubscription,
    this.image,
    this.nextSession,
    this.programType,
    this.numberOfSessions,
    this.instructurs,
    this.specialFor,
    this.numberOfStudents,
    this.price,
    this.currency,
  });
}

class InstructurEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "image")
  String? image;

  InstructurEntity({this.id, this.name, this.image});
}

class StudentEntity {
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
  @JsonKey(name: "bonus")
  String? bonus;
  @JsonKey(name: "childrens")
  List<StudentModel>? childrens;
  @JsonKey(name: "age")
  String? age;
  @JsonKey(name: "token")
  dynamic token;
  @JsonKey(name: "is_guest")
  dynamic isGuest;
  @JsonKey(name: "fcm_token")
  dynamic fcmToken;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "last_active_at")
  DateTime? lastActiveAt;
  @JsonKey(name: "renew_data")
  DateTime? renewData;
  @JsonKey(name: "status_label")
  StatusLabelModel? statusLabel;
  @JsonKey(name: "programs")
  List<ProgramElementModel>? programs;
  @JsonKey(name: "chat_id")
  int? chatId;

  StudentEntity({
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
  });
}

class ProgramElementEntity {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "image")
  String? image;

  ProgramElementEntity({this.title, this.image});
}

class StatusLabelEntity {
  @JsonKey(name: "label")
  String? label;
  @JsonKey(name: "color")
  String? color;

  StatusLabelEntity({this.label, this.color});
}
