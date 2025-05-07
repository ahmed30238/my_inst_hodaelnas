import 'package:eazifly/domain/entities/instructor_availability_time_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'instructor_availability_model.g.dart';

@JsonSerializable(explicitToJson: true)
class InstructorAvailabilityModel extends InstructorAvailabilityEntities {
  InstructorAvailabilityModel();

  factory InstructorAvailabilityModel.fromJson(Map<String, dynamic> json) =>
      _$InstructorAvailabilityModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstructorAvailabilityModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class InstructorAvailabilityDataModel extends InstructorAvailabilityDataEntities{
  InstructorAvailabilityDataModel();

  factory InstructorAvailabilityDataModel.fromJson(Map<String, dynamic> json) =>
      _$InstructorAvailabilityDataModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$InstructorAvailabilityDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class InstructorAvailabilityTimeModel extends InstructorAvailabilityTimeEntities {

  InstructorAvailabilityTimeModel();

  factory InstructorAvailabilityTimeModel.fromJson(Map<String, dynamic> json) =>
      _$InstructorAvailabilityTimeModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstructorAvailabilityTimeModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class InstructorSpecializationModel extends InstructorSpecializationEntities{


  InstructorSpecializationModel();

  factory InstructorSpecializationModel.fromJson(Map<String, dynamic> json) =>
      _$InstructorSpecializationModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstructorSpecializationModelToJson(this);
}

class PostAvailabilityTimeDataToJson {
  final int instructorId;
  final List<DayAvailabilityToJson> availability;

  PostAvailabilityTimeDataToJson({
    required this.instructorId,
    required this.availability,
  });

  Map<String, dynamic> toJson() {
    return {
      'instructor_id': instructorId,
      'availability': availability.map((day) => day.toJson()).toList(),
    };
  }
}

class DayAvailabilityToJson {
  final String day;
  final List<TimeSlotToJson> timeSlots;

  DayAvailabilityToJson({
    required this.day,
    required this.timeSlots,
  });

  Map<String, dynamic> toJson() {
    return {
      'day': day,
      'time_slots': timeSlots.map((slot) => slot.toJson()).toList(),
    };
  }
}

class TimeSlotToJson {
  final String startTime;
  final String endTime;

  TimeSlotToJson({
    required this.startTime,
    required this.endTime,
  });

  Map<String, dynamic> toJson() {
    return {
      'start_time': startTime,
      'end_time': endTime,
    };
  }
}