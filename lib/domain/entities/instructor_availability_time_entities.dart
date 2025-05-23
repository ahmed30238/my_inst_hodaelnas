import 'package:eazifly/data/models/instructor_availability_model.dart';
import 'package:json_annotation/json_annotation.dart';

class InstructorAvailabilityEntities {
  @JsonKey(name: "data")
  List<InstructorAvailabilityDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  InstructorAvailabilityEntities({this.data, this.status, this.message});
}

class InstructorAvailabilityDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "day")
  String? day;
  @JsonKey(name: "start_time")
  String? startTime;
  @JsonKey(name: "end_time")
  String? endTime;
  InstructorAvailabilityDatumEntities({
    this.id,
    this.day,
    this.startTime,
    this.endTime,
  });
}
