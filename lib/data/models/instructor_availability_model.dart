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
class InstructorAvailabilityDataModel
    extends InstructorAvailabilityDatumEntities {
  InstructorAvailabilityDataModel();

  factory InstructorAvailabilityDataModel.fromJson(Map<String, dynamic> json) =>
      _$InstructorAvailabilityDataModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$InstructorAvailabilityDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class InstructorAvailabilityDayModel {
  InstructorAvailabilityDayModel();

  factory InstructorAvailabilityDayModel.fromJson(Map<String, dynamic> json) =>
      _$InstructorAvailabilityDayModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstructorAvailabilityDayModelToJson(this);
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
