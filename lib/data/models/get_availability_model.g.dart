// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_availability_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAvailabilityModel _$GetAvailabilityModelFromJson(
        Map<String, dynamic> json) =>
    GetAvailabilityModel()
      ..data = json['data'] == null
          ? null
          : GetAvailabilityDataModel.fromJson(
              json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetAvailabilityModelToJson(
        GetAvailabilityModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

GetAvailabilityDataModel _$GetAvailabilityDataModelFromJson(
        Map<String, dynamic> json) =>
    GetAvailabilityDataModel()
      ..friday = (json['Friday'] as List<dynamic>?)
          ?.map((e) =>
              GetAvailabilityDayModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..monday = (json['Monday'] as List<dynamic>?)
          ?.map((e) =>
              GetAvailabilityDayModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..saturday = (json['Saturday'] as List<dynamic>?)
          ?.map((e) =>
              GetAvailabilityDayModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..sunday = (json['Sunday'] as List<dynamic>?)
          ?.map((e) =>
              GetAvailabilityDayModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..thursday = (json['Thursday'] as List<dynamic>?)
          ?.map((e) =>
              GetAvailabilityDayModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..tuesday = (json['Tuesday'] as List<dynamic>?)
          ?.map((e) =>
              GetAvailabilityDayModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..wednesday = (json['Wednesday'] as List<dynamic>?)
          ?.map((e) =>
              GetAvailabilityDayModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetAvailabilityDataModelToJson(
        GetAvailabilityDataModel instance) =>
    <String, dynamic>{
      'Friday': instance.friday?.map((e) => e.toJson()).toList(),
      'Monday': instance.monday?.map((e) => e.toJson()).toList(),
      'Saturday': instance.saturday?.map((e) => e.toJson()).toList(),
      'Sunday': instance.sunday?.map((e) => e.toJson()).toList(),
      'Thursday': instance.thursday?.map((e) => e.toJson()).toList(),
      'Tuesday': instance.tuesday?.map((e) => e.toJson()).toList(),
      'Wednesday': instance.wednesday?.map((e) => e.toJson()).toList(),
    };

GetAvailabilityDayModel _$GetAvailabilityDayModelFromJson(
        Map<String, dynamic> json) =>
    GetAvailabilityDayModel()
      ..startTime = json['start_time'] as String?
      ..endTime = json['end_time'] as String?;

Map<String, dynamic> _$GetAvailabilityDayModelToJson(
        GetAvailabilityDayModel instance) =>
    <String, dynamic>{
      'start_time': instance.startTime,
      'end_time': instance.endTime,
    };
