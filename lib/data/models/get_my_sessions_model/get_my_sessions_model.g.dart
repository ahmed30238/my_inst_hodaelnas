// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_my_sessions_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMySessionsModel _$GetMySessionsModelFromJson(Map<String, dynamic> json) =>
    GetMySessionsModel(
      (json['data'] as List<dynamic>?)
          ?.map((e) => SessionsDatumModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      (json['status'] as num?)?.toInt(),
      json['message'] as String?,
    );

Map<String, dynamic> _$GetMySessionsModelToJson(GetMySessionsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

SessionsDatumModel _$SessionsDatumModelFromJson(Map<String, dynamic> json) =>
    SessionsDatumModel(
      id: (json['id'] as num?)?.toInt(),
      instructor: json['instructor'] as String?,
      user: json['user'] as String?,
      meetingUrl: json['meeting_url'] as String?,
      sessionDate: json['session_date'] == null
          ? null
          : DateTime.parse(json['session_date'] as String),
      sessionTime: json['session_time'] as String?,
      sessionDatetime: json['session_datetime'] == null
          ? null
          : DateTime.parse(json['session_datetime'] as String),
      duration: (json['duration'] as num?)?.toInt(),
      program: json['program'] as String?,
      status: json['status'] as String?,
      sessionAssignments: json['session_assignments'] as List<dynamic>?,
    );

Map<String, dynamic> _$SessionsDatumModelToJson(SessionsDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'instructor': instance.instructor,
      'user': instance.user,
      'meeting_url': instance.meetingUrl,
      'session_date': instance.sessionDate?.toIso8601String(),
      'session_time': instance.sessionTime,
      'session_datetime': instance.sessionDatetime?.toIso8601String(),
      'duration': instance.duration,
      'program': instance.program,
      'status': instance.status,
      'session_assignments': instance.sessionAssignments,
    };
