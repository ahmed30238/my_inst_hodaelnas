// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_availability_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAvailabilityModel _$GetAvailabilityModelFromJson(
        Map<String, dynamic> json) =>
    GetAvailabilityModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) =>
              GetAvailabilityDatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetAvailabilityModelToJson(
        GetAvailabilityModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetAvailabilityDatumModel _$GetAvailabilityDatumModelFromJson(
        Map<String, dynamic> json) =>
    GetAvailabilityDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..day = json['day'] as String?
      ..startTime = json['start_time'] as String?
      ..endTime = json['end_time'] as String?;

Map<String, dynamic> _$GetAvailabilityDatumModelToJson(
        GetAvailabilityDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'day': instance.day,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
    };
