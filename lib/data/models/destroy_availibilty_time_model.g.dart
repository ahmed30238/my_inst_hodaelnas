// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'destroy_availibilty_time_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DestroyAvailabilityTimeModel _$DestroyAvailabilityTimeModelFromJson(
        Map<String, dynamic> json) =>
    DestroyAvailabilityTimeModel()
      ..data = json['data']
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$DestroyAvailabilityTimeModelToJson(
        DestroyAvailabilityTimeModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'status': instance.status,
      'message': instance.message,
    };
