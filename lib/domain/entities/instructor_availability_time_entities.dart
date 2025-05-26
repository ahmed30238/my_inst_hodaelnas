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

class InstructorAvailabilityDatumEntities {
  @JsonKey(name: "Friday")
  List<InstructorAvailabilityDayModel>? friday;
  @JsonKey(name: "Monday")
  List<InstructorAvailabilityDayModel>? monday;
  @JsonKey(name: "Saturday")
  List<InstructorAvailabilityDayModel>? saturday;
  @JsonKey(name: "Sunday")
  List<InstructorAvailabilityDayModel>? sunday;
  @JsonKey(name: "Thursday")
  List<InstructorAvailabilityDayModel>? thursday;
  @JsonKey(name: "Tuesday")
  List<InstructorAvailabilityDayModel>? tuesday;
  @JsonKey(name: "Wednesday")
  List<InstructorAvailabilityDayModel>? wednesday;
  InstructorAvailabilityDatumEntities({
    this.friday,
    this.monday,
    this.saturday,
    this.sunday,
    this.thursday,
    this.tuesday,
    this.wednesday,
  });
}

class InstructorAvailabilityDayEntities {
  @JsonKey(name: "start_time")
  String? startTime;
  @JsonKey(name: "end_time")
  String? endTime;
  InstructorAvailabilityDayEntities({
    this.startTime,
    this.endTime,
  });
}
