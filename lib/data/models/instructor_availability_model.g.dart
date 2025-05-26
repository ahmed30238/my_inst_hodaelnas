// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instructor_availability_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InstructorAvailabilityModel _$InstructorAvailabilityModelFromJson(
        Map<String, dynamic> json) =>
    InstructorAvailabilityModel()
      ..data = json['data'] == null
          ? null
          : InstructorAvailabilityDataModel.fromJson(
              json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$InstructorAvailabilityModelToJson(
        InstructorAvailabilityModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

InstructorAvailabilityDataModel _$InstructorAvailabilityDataModelFromJson(
        Map<String, dynamic> json) =>
    InstructorAvailabilityDataModel()
      ..friday = (json['Friday'] as List<dynamic>?)
          ?.map((e) => InstructorAvailabilityDayModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..monday = (json['Monday'] as List<dynamic>?)
          ?.map((e) => InstructorAvailabilityDayModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..saturday = (json['Saturday'] as List<dynamic>?)
          ?.map((e) => InstructorAvailabilityDayModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..sunday = (json['Sunday'] as List<dynamic>?)
          ?.map((e) => InstructorAvailabilityDayModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..thursday = (json['Thursday'] as List<dynamic>?)
          ?.map((e) => InstructorAvailabilityDayModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..tuesday = (json['Tuesday'] as List<dynamic>?)
          ?.map((e) => InstructorAvailabilityDayModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..wednesday = (json['Wednesday'] as List<dynamic>?)
          ?.map((e) => InstructorAvailabilityDayModel.fromJson(
              e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$InstructorAvailabilityDataModelToJson(
        InstructorAvailabilityDataModel instance) =>
    <String, dynamic>{
      'Friday': instance.friday?.map((e) => e.toJson()).toList(),
      'Monday': instance.monday?.map((e) => e.toJson()).toList(),
      'Saturday': instance.saturday?.map((e) => e.toJson()).toList(),
      'Sunday': instance.sunday?.map((e) => e.toJson()).toList(),
      'Thursday': instance.thursday?.map((e) => e.toJson()).toList(),
      'Tuesday': instance.tuesday?.map((e) => e.toJson()).toList(),
      'Wednesday': instance.wednesday?.map((e) => e.toJson()).toList(),
    };

InstructorAvailabilityDayModel _$InstructorAvailabilityDayModelFromJson(
        Map<String, dynamic> json) =>
    InstructorAvailabilityDayModel();

Map<String, dynamic> _$InstructorAvailabilityDayModelToJson(
        InstructorAvailabilityDayModel instance) =>
    <String, dynamic>{};
