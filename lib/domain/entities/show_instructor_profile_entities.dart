import 'package:eazifly/data/models/auth/show_instructor_profile_model.dart';
import 'package:json_annotation/json_annotation.dart';

class ShowInstructorProfileEntities {
  @JsonKey(name: "data")
  ShowInstructorProfileDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  ShowInstructorProfileEntities({
    this.data,
    this.status,
    this.message,
  });
}

class ShowInstructorProfileDataEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name_en")
  String? nameEn;
  @JsonKey(name: "name_ar")
  String? nameAr;
  @JsonKey(name: "phone")
  String? phone;
  @JsonKey(name: "status")
  ShowInstructorProfileStatusModel? status;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "amount_per_hour")
  dynamic amountPerHour;
  @JsonKey(name: "whats_app")
  String? whatsApp;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "address")
  String? address;
  @JsonKey(name: "age")
  String? age;
  @JsonKey(name: "experience_years")
  String? experienceYears;
  @JsonKey(name: "gender")
  String? gender;
  @JsonKey(name: "can_approve_question")
  String? canApproveQuestion;
  @JsonKey(name: "image")
  String? image;
  @JsonKey(name: "specializations")
  List<ShowInstructorProfileSpecializationModel>? specializations;
  @JsonKey(name: "instructor_payment_method_id")
  int? instructorPaymentMethodId;
  @JsonKey(name: "links")
  List<ShowInstructorProfileLinkModel>? links;
  @JsonKey(name: "token")
  dynamic token;

  ShowInstructorProfileDataEntities({
    this.id,
    this.nameEn,
    this.nameAr,
    this.phone,
    this.status,
    this.email,
    this.amountPerHour,
    this.whatsApp,
    this.createdAt,
    this.address,
    this.age,
    this.experienceYears,
    this.gender,
    this.canApproveQuestion,
    this.image,
    this.specializations,
    this.instructorPaymentMethodId,
    this.links,
    this.token,
  });
}

class ShowInstructorProfileLinkEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "icon")
  dynamic icon;
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "link")
  String? link;

  ShowInstructorProfileLinkEntities({
    this.id,
    this.title,
    this.icon,
    this.type,
    this.link,
  });
}

class ShowInstructorProfileSpecializationEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "title_ar")
  String? titleAr;
  @JsonKey(name: "title_en")
  String? titleEn;

  ShowInstructorProfileSpecializationEntities({
    this.id,
    this.title,
    this.createdAt,
    this.titleAr,
    this.titleEn,
  });
}

class ShowInstructorProfileStatusEntities {
  @JsonKey(name: "label")
  String? label;
  @JsonKey(name: "key")
  String? key;
  @JsonKey(name: "color")
  String? color;

  ShowInstructorProfileStatusEntities({
    this.label,
    this.key,
    this.color,
  });
}