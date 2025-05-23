// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instructor_availability_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InstructorAvailabilityModel _$InstructorAvailabilityModelFromJson(
        Map<String, dynamic> json) =>
    InstructorAvailabilityModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => InstructorAvailabilityDatumModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$InstructorAvailabilityModelToJson(
        InstructorAvailabilityModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

InstructorAvailabilityDatumModel _$InstructorAvailabilityDatumModelFromJson(
        Map<String, dynamic> json) =>
    InstructorAvailabilityDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..day = json['day'] as String?
      ..startTime = json['start_time'] as String?
      ..endTime = json['end_time'] as String?;

Map<String, dynamic> _$InstructorAvailabilityDatumModelToJson(
        InstructorAvailabilityDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'day': instance.day,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
    };
