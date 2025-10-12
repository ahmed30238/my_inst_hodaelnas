import 'package:eazifly/data/models/auth/login_model.dart';
import 'package:json_annotation/json_annotation.dart';

class LoginEntities {
  @JsonKey(name: "data")
  LoginDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  LoginEntities({this.data, this.status, this.message});
}

class DataEntities {
  static int? customInt(val) => int.tryParse(val?.toString() ?? "");
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name_en")
  String? nameEn;
  @JsonKey(name: "name_ar")
  String? nameAr;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "phone")
  String? phone;
  @JsonKey(name: "whats_app")
  String? whatsApp;
  @JsonKey(name: "address")
  String? address;
  @JsonKey(name: "age", fromJson: customInt)
  int? age;
  @JsonKey(name: "gender")
  String? gender;
  @JsonKey(name: "can_approve_question")
  String? canApproveQuestion;
  @JsonKey(name: "image")
  String? image;
  @JsonKey(name: "specializations")
  List<Specialization>? specializations;
  @JsonKey(name: "instructor_payment_method_id")
  int? instructorPaymentMethodId;
  @JsonKey(name: "token")
  String? token;
  @JsonKey(name: "links")
  List<HostLinksModel>? links;

  DataEntities({
    this.id,
    this.nameEn,
    this.nameAr,
    this.phone,
    this.whatsApp,
    this.address,
    this.age,
    this.gender,
    this.canApproveQuestion,
    this.image,
    this.specializations,
    this.instructorPaymentMethodId,
    this.token,
    this.name,
    this.email,
    this.links,
  });
}

class SpecializationEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;

  SpecializationEntities({this.id, this.title});
}

class HostLinksEntities {
  int? id;
  String? title;
  String? icon;
  String? type;
  String? link;

  HostLinksEntities({this.title, this.id, this.type, this.icon, this.link});
}
