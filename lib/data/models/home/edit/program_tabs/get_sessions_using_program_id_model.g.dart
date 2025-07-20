// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_sessions_using_program_id_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetSessionUsingProgramIdModel _$GetSessionUsingProgramIdModelFromJson(
        Map<String, dynamic> json) =>
    GetSessionUsingProgramIdModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => GetMySessionsSessionsDatumModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?
      ..meta = json['meta'] == null
          ? null
          : GetMySessionsMetaModel.fromJson(
              json['meta'] as Map<String, dynamic>)
      ..links = json['links'] == null
          ? null
          : GetMySessionsLinksModel.fromJson(
              json['links'] as Map<String, dynamic>);

Map<String, dynamic> _$GetSessionUsingProgramIdModelToJson(
        GetSessionUsingProgramIdModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
      'meta': instance.meta?.toJson(),
      'links': instance.links?.toJson(),
    };

GetSessionsUsingProgramIdDatumModel
    _$GetSessionsUsingProgramIdDatumModelFromJson(Map<String, dynamic> json) =>
        GetSessionsUsingProgramIdDatumModel()
          ..id = (json['id'] as num?)?.toInt()
          ..instructor = json['instructor'] as String?
          ..instructorId = json['instructor_id'] as String?
          ..users = (json['users'] as List<dynamic>?)
              ?.map((e) =>
                  GetMySessionsUsersModel.fromJson(e as Map<String, dynamic>))
              .toList()
          ..meetingUrl = json['meeting_url'] as String?
          ..day = json['day'] as String?
          ..sessionDate = json['session_date'] == null
              ? null
              : DateTime.parse(json['session_date'] as String)
          ..sessionTime = json['session_time'] as String?
          ..sessionTimeTo = json['session_time_to'] as String?
          ..sessionDatetime = json['session_datetime'] == null
              ? null
              : DateTime.parse(json['session_datetime'] as String)
          ..duration = json['duration'] as String?
          ..studentJoinTime = json['student_join_time'] == null
              ? null
              : DateTime.parse(json['student_join_time'] as String)
          ..instructorJoinTime = json['instructor_join_time'] == null
              ? null
              : DateTime.parse(json['instructor_join_time'] as String)
          ..programTitle = json['program_title'] as String?
          ..programId = json['program_id'] as String?
          ..status = json['status'] == null
              ? null
              : GetMySessionsStatusModel.fromJson(
                  json['status'] as Map<String, dynamic>);

Map<String, dynamic> _$GetSessionsUsingProgramIdDatumModelToJson(
        GetSessionsUsingProgramIdDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'instructor': instance.instructor,
      'instructor_id': instance.instructorId,
      'users': instance.users?.map((e) => e.toJson()).toList(),
      'meeting_url': instance.meetingUrl,
      'day': instance.day,
      'session_date': instance.sessionDate?.toIso8601String(),
      'session_time': instance.sessionTime,
      'session_time_to': instance.sessionTimeTo,
      'session_datetime': instance.sessionDatetime?.toIso8601String(),
      'duration': instance.duration,
      'student_join_time': instance.studentJoinTime?.toIso8601String(),
      'instructor_join_time': instance.instructorJoinTime?.toIso8601String(),
      'program_title': instance.programTitle,
      'program_id': instance.programId,
      'status': instance.status?.toJson(),
    };

GetSessionUsingProgramIdUserModel _$GetSessionUsingProgramIdUserModelFromJson(
        Map<String, dynamic> json) =>
    GetSessionUsingProgramIdUserModel()
      ..id = (json['id'] as num?)?.toInt()
      ..userName = json['user_name'] as String?
      ..userImage = json['user_image'] as String?;

Map<String, dynamic> _$GetSessionUsingProgramIdUserModelToJson(
        GetSessionUsingProgramIdUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_name': instance.userName,
      'user_image': instance.userImage,
    };
