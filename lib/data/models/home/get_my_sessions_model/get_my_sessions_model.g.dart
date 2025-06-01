// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_my_sessions_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMySessionsModel _$GetMySessionsModelFromJson(Map<String, dynamic> json) =>
    GetMySessionsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => SessionsDatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetMySessionsModelToJson(GetMySessionsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

SessionsDatumModel _$SessionsDatumModelFromJson(Map<String, dynamic> json) =>
    SessionsDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..instructor = json['instructor'] as String?
      ..users = (json['users'] as List<dynamic>?)
          ?.map((e) =>
              GetMySessionsUsersModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..meetingUrl = json['meeting_url'] as String?
      ..sessionDate = json['session_date'] == null
          ? null
          : DateTime.parse(json['session_date'] as String)
      ..sessionTime = json['session_time'] as String?
      ..sessionDatetime = json['session_datetime'] == null
          ? null
          : DateTime.parse(json['session_datetime'] as String)
      ..duration = json['duration'] as String?
      ..programTitle = json['program_title'] as String?
      ..programId = json['program_id'] as String?
      ..status = json['status'] as String?;

Map<String, dynamic> _$SessionsDatumModelToJson(SessionsDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'instructor': instance.instructor,
      'users': instance.users?.map((e) => e.toJson()).toList(),
      'meeting_url': instance.meetingUrl,
      'session_date': instance.sessionDate?.toIso8601String(),
      'session_time': instance.sessionTime,
      'session_datetime': instance.sessionDatetime?.toIso8601String(),
      'duration': instance.duration,
      'program_title': instance.programTitle,
      'program_id': instance.programId,
      'status': instance.status,
    };

GetMySessionsUsersModel _$GetMySessionsUsersModelFromJson(
        Map<String, dynamic> json) =>
    GetMySessionsUsersModel()
      ..id = (json['id'] as num?)?.toInt()
      ..userName = json['user_name'] as String?;

Map<String, dynamic> _$GetMySessionsUsersModelToJson(
        GetMySessionsUsersModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_name': instance.userName,
    };
