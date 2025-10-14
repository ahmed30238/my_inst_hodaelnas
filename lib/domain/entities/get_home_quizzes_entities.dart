import 'package:eazifly/data/models/home/edit/quizzes/get_home_quizzes.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../data/models/details/get_user_reports_model.dart';

class GetHomeQuizzesEntities {
  @JsonKey(name: "data")
  List<GetHomeQuizzesDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "meta")
  MetaModel? meta;
  @JsonKey(name: "links")
  LinksModel? links;
  GetHomeQuizzesEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetHomeQuizzesDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "program_title")
  String? programTitle;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "program_id")
  int? programId;
  @JsonKey(name: "students")
  List<HomeGetQuizzesStudentModel>? students;
  GetHomeQuizzesDatumEntities({
    this.id,
    this.programTitle,
    this.title,
    this.status,
    this.programId,
    this.students,
  });
}

class HomeGetQuizzesStudentEntities {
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
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "quiz_status")
  String? quizStatus;

  HomeGetQuizzesStudentEntities({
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
    this.createdAt,
    this.quizStatus,
  });
}

class MetaEntity {
  @JsonKey(name: "current_page")
  int? currentPage;
  @JsonKey(name: "last_page")
  int? lastPage;
  @JsonKey(name: "per_page")
  int? perPage;
  @JsonKey(name: "total")
  int? total;
  MetaEntity({
    this.currentPage,
    this.lastPage,
    this.perPage,
    this.total,
  });
}

class LinksEntity {
  LinksEntity();
}
