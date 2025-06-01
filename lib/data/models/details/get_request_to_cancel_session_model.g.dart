// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_request_to_cancel_session_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetRequestToCancelSessionsModel _$GetRequestToCancelSessionsModelFromJson(
        Map<String, dynamic> json) =>
    GetRequestToCancelSessionsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => GetRequestToCancelSessionsDatumModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetRequestToCancelSessionsModelToJson(
        GetRequestToCancelSessionsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetRequestToCancelSessionsDatumModel
    _$GetRequestToCancelSessionsDatumModelFromJson(Map<String, dynamic> json) =>
        GetRequestToCancelSessionsDatumModel()
          ..id = (json['id'] as num?)?.toInt()
          ..status = json['status'] as String?
          ..reason = json['reason'] as String?
          ..notes = json['notes'];

Map<String, dynamic> _$GetRequestToCancelSessionsDatumModelToJson(
        GetRequestToCancelSessionsDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'reason': instance.reason,
      'notes': instance.notes,
    };
