import 'package:eazifly/data/models/get_availability_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetAvailabilityEntities {
  @JsonKey(name: "data")
  GetAvailabilityDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetAvailabilityEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetAvailabilityDataEntities {
  @JsonKey(name: "Friday")
  List<GetAvailabilityDayModel>? friday;
  @JsonKey(name: "Monday")
  List<GetAvailabilityDayModel>? monday;
  @JsonKey(name: "Saturday")
  List<GetAvailabilityDayModel>? saturday;
  @JsonKey(name: "Sunday")
  List<GetAvailabilityDayModel>? sunday;
  @JsonKey(name: "Thursday")
  List<GetAvailabilityDayModel>? thursday;
  @JsonKey(name: "Tuesday")
  List<GetAvailabilityDayModel>? tuesday;
  @JsonKey(name: "Wednesday")
  List<GetAvailabilityDayModel>? wednesday;

  GetAvailabilityDataEntities({
    this.friday,
    this.monday,
    this.saturday,
    this.sunday,
    this.thursday,
    this.tuesday,
    this.wednesday,
  });
}

class GetAvailabilityDayEntities {
  @JsonKey(name: "start_time")
  String? startTime;
  @JsonKey(name: "end_time")
  String? endTime;
  GetAvailabilityDayEntities({
    this.startTime,
    this.endTime,
  });
}
