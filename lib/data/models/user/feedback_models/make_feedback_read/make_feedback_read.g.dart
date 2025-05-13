// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'make_feedback_read.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MakeFeedbackReadModel _$MakeFeedbackReadModelFromJson(
        Map<String, dynamic> json) =>
    MakeFeedbackReadModel()
      ..data = json['data']
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$MakeFeedbackReadModelToJson(
        MakeFeedbackReadModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'status': instance.status,
      'message': instance.message,
    };
