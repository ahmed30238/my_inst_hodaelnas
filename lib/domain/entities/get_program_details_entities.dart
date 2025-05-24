import 'package:eazifly/data/models/get_program_details_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetProgramDetailsEntities {
  @JsonKey(name: "data")
  GetProgramDetailsDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetProgramDetailsEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetProgramDetailsDataEntities {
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
  @JsonKey(name: "limit_users")
  String? limitUsers;
  @JsonKey(name: "why_us")
  String? whyUs;
  @JsonKey(name: "learning_track")
  String? learningTrack;
  @JsonKey(name: "program_type")
  String? programType;
  @JsonKey(name: "special_for")
  String? specialFor;
  @JsonKey(name: "installment")
  String? installment;
  @JsonKey(name: "category")
  String? category;
  @JsonKey(name: "image")
  dynamic image;
  @JsonKey(name: "specialization")
  String? specialization;
  @JsonKey(name: "number of students")
  int? numberOfStudents;
  @JsonKey(name: "users")
  List<GetProgramDetailsUserModel>? users;

  GetProgramDetailsDataEntities({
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
    this.limitUsers,
    this.whyUs,
    this.learningTrack,
    this.programType,
    this.specialFor,
    this.installment,
    this.category,
    this.image,
    this.specialization,
    this.numberOfStudents,
    this.users,
  });
}

class GetProgramDetailsUserEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "email")
  String? email;
  @JsonKey(name: "image")
  String? image;
  GetProgramDetailsUserEntities({
    this.id,
    this.name,
    this.email,
    this.image,
  });
}
