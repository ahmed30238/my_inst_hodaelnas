import 'package:eazifly/data/models/instructor_availability_model.dart';
import 'package:json_annotation/json_annotation.dart';

class InstructorAvailabilityEntities {
  @JsonKey(name: "data")
  InstructorAvailabilityDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  InstructorAvailabilityEntities({this.data, this.status, this.message});
}

class InstructorAvailabilityDataEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name_en")
  String? nameEn;
  @JsonKey(name: "name_ar")
  String? nameAr;
  @JsonKey(name: "phone")
  String? phone;
  @JsonKey(name: "whats_app")
  String? whatsApp;
  @JsonKey(name: "address")
  String? address;
  @JsonKey(name: "age")
  int? age;
  @JsonKey(name: "gender")
  String? gender;
  @JsonKey(name: "can_approve_question")
  String? canApproveQuestion;
  @JsonKey(name: "image")
  String? image;
  @JsonKey(name: "AvailabilityTime")
  List<InstructorAvailabilityTimeModel>? availabilityTime;
  @JsonKey(name: "specializations")
  List<InstructorSpecializationModel>? specializations;
  @JsonKey(name: "token")
  dynamic token;
  InstructorAvailabilityDataEntities({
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
    this.availabilityTime,
    this.specializations,
    this.token,
  });
}

class InstructorAvailabilityTimeEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "day")
  String? day;
  @JsonKey(name: "start_time")
  String? startTime;
  @JsonKey(name: "end_time")
  String? endTime;

  InstructorAvailabilityTimeEntities({
    this.id,
    this.day,
    this.startTime,
    this.endTime,
  });
}

class InstructorSpecializationEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  InstructorSpecializationEntities({
    this.id,
    this.title,
  });
}
