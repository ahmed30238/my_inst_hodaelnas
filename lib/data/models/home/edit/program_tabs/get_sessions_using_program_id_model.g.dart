// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_sessions_using_program_id_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetSessionUsingProgramIdModel _$GetSessionUsingProgramIdModelFromJson(
        Map<String, dynamic> json) =>
    GetSessionUsingProgramIdModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => SessionsDatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetSessionUsingProgramIdModelToJson(
        GetSessionUsingProgramIdModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetSessionsUsingProgramIdDatumModel
    _$GetSessionsUsingProgramIdDatumModelFromJson(Map<String, dynamic> json) =>
        GetSessionsUsingProgramIdDatumModel()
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

Map<String, dynamic> _$GetSessionsUsingProgramIdDatumModelToJson(
        GetSessionsUsingProgramIdDatumModel instance) =>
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

GetSessionUsingProgramIdUserModel _$GetSessionUsingProgramIdUserModelFromJson(
        Map<String, dynamic> json) =>
    GetSessionUsingProgramIdUserModel()
      ..id = (json['id'] as num?)?.toInt()
      ..userName = json['user_name'] as String?;

Map<String, dynamic> _$GetSessionUsingProgramIdUserModelToJson(
        GetSessionUsingProgramIdUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_name': instance.userName,
    };
