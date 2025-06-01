// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_session_report_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostSessionReportModel _$PostSessionReportModelFromJson(
        Map<String, dynamic> json) =>
    PostSessionReportModel()
      ..data = json['data']
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$PostSessionReportModelToJson(
        PostSessionReportModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'status': instance.status,
      'message': instance.message,
    };
