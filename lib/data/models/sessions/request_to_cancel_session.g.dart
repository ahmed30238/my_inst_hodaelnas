// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_to_cancel_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostCancelSessionModel _$PostCancelSessionModelFromJson(
        Map<String, dynamic> json) =>
    PostCancelSessionModel()
      ..data = json['data']
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$PostCancelSessionModelToJson(
        PostCancelSessionModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'status': instance.status,
      'message': instance.message,
    };
