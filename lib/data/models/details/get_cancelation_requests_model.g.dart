// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_cancelation_requests_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetCancelationRequestsModel _$GetCancelationRequestsModelFromJson(
        Map<String, dynamic> json) =>
    GetCancelationRequestsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) =>
              CancelationRequestDatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetCancelationRequestsModelToJson(
        GetCancelationRequestsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

CancelationRequestDatumModel _$CancelationRequestDatumModelFromJson(
        Map<String, dynamic> json) =>
    CancelationRequestDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..status = json['status'] as String?
      ..reason = json['reason'] as String?
      ..notes = json['notes'] as String?
      ..session = json['session'] == null
          ? null
          : GetCancelationRequestsSessionModel.fromJson(
              json['session'] as Map<String, dynamic>);

Map<String, dynamic> _$CancelationRequestDatumModelToJson(
        CancelationRequestDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'reason': instance.reason,
      'notes': instance.notes,
      'session': instance.session?.toJson(),
    };

GetCancelationRequestsSessionModel _$GetCancelationRequestsSessionModelFromJson(
        Map<String, dynamic> json) =>
    GetCancelationRequestsSessionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..instructor = json['instructor'] as String?
      ..instructorId = json['instructor_id'] as String?
      ..users = (json['users'] as List<dynamic>?)
          ?.map((e) => GetCancelationRequestsUserModel.fromJson(
              e as Map<String, dynamic>))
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
      ..studentJoinTime = json['student_join_time']
      ..instructorJoinTime = json['instructor_join_time']
      ..programTitle = json['program_title'] as String?
      ..programId = json['program_id'] as String?
      ..status = json['status'] == null
          ? null
          : GetCancelationRequestsStatusModel.fromJson(
              json['status'] as Map<String, dynamic>);

Map<String, dynamic> _$GetCancelationRequestsSessionModelToJson(
        GetCancelationRequestsSessionModel instance) =>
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
      'student_join_time': instance.studentJoinTime,
      'instructor_join_time': instance.instructorJoinTime,
      'program_title': instance.programTitle,
      'program_id': instance.programId,
      'status': instance.status?.toJson(),
    };

GetCancelationRequestsStatusModel _$GetCancelationRequestsStatusModelFromJson(
        Map<String, dynamic> json) =>
    GetCancelationRequestsStatusModel()
      ..label = json['label'] as String?
      ..key = json['key'] as String?
      ..color = json['color'] as String?;

Map<String, dynamic> _$GetCancelationRequestsStatusModelToJson(
        GetCancelationRequestsStatusModel instance) =>
    <String, dynamic>{
      'label': instance.label,
      'key': instance.key,
      'color': instance.color,
    };

GetCancelationRequestsUserModel _$GetCancelationRequestsUserModelFromJson(
        Map<String, dynamic> json) =>
    GetCancelationRequestsUserModel()
      ..id = (json['id'] as num?)?.toInt()
      ..userName = json['user_name'] as String?
      ..userImage = json['user_image'] as String?;

Map<String, dynamic> _$GetCancelationRequestsUserModelToJson(
        GetCancelationRequestsUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_name': instance.userName,
      'user_image': instance.userImage,
    };
