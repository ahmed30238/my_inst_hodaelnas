import 'package:eazifly/data/models/get_availability_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetAvailabilityEntities {
  @JsonKey(name: "data")
  List<GetAvailabilityDatumModel>? data;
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

class GetAvailabilityDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "day")
  String? day;
  @JsonKey(name: "start_time")
  String? startTime;
  @JsonKey(name: "end_time")
  String? endTime;
  GetAvailabilityDatumEntities({
    this.id,
    this.day,
    this.startTime,
    this.endTime,
  });
}
