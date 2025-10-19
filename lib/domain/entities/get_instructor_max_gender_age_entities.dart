import 'package:eazifly/data/models/instructor_max_gender_age/get_instructor_max_gender_age_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetInstructorMaxGenderAgeEntity {
  @JsonKey(name: "data")
  List<GetInstructorMaxGenderAgeDatumModel>? data;

  @JsonKey(name: "status")
  int? status;

  @JsonKey(name: "message")
  String? message;

  GetInstructorMaxGenderAgeEntity({
    this.data,
    this.status,
    this.message,
  });
}

class GetInstructorMaxGenderAgeDatumEntity {
  @JsonKey(name: "id")
  int? id;

  @JsonKey(name: "gender")
  String? gender;

  @JsonKey(name: "from")
  String? from;

  @JsonKey(name: "to")
  String? to;

  GetInstructorMaxGenderAgeDatumEntity({
    this.id,
    this.gender,
    this.from,
    this.to,
  });
}