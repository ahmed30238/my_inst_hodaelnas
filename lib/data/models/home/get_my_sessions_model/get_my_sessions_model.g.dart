// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_my_sessions_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMySessionsModel _$GetMySessionsModelFromJson(Map<String, dynamic> json) =>
    GetMySessionsModel()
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

Map<String, dynamic> _$GetMySessionsModelToJson(GetMySessionsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
      'meta': instance.meta?.toJson(),
      'links': instance.links?.toJson(),
    };

GetMySessionsSessionsDatumModel _$GetMySessionsSessionsDatumModelFromJson(
        Map<String, dynamic> json) =>
    GetMySessionsSessionsDatumModel()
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

Map<String, dynamic> _$GetMySessionsSessionsDatumModelToJson(
        GetMySessionsSessionsDatumModel instance) =>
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

GetMySessionsStatusModel _$GetMySessionsStatusModelFromJson(
        Map<String, dynamic> json) =>
    GetMySessionsStatusModel()
      ..label = json['label'] as String?
      ..color = json['color'] as String?
      ..key = json['key'] as String?;

Map<String, dynamic> _$GetMySessionsStatusModelToJson(
        GetMySessionsStatusModel instance) =>
    <String, dynamic>{
      'label': instance.label,
      'color': instance.color,
      'key': instance.key,
    };

GetMySessionsUsersModel _$GetMySessionsUsersModelFromJson(
        Map<String, dynamic> json) =>
    GetMySessionsUsersModel()
      ..id = (json['id'] as num?)?.toInt()
      ..userName = json['user_name'] as String?
      ..userImage = json['user_image'] as String?;

Map<String, dynamic> _$GetMySessionsUsersModelToJson(
        GetMySessionsUsersModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_name': instance.userName,
      'user_image': instance.userImage,
    };

GetMySessionsLinksModel _$GetMySessionsLinksModelFromJson(
        Map<String, dynamic> json) =>
    GetMySessionsLinksModel();

Map<String, dynamic> _$GetMySessionsLinksModelToJson(
        GetMySessionsLinksModel instance) =>
    <String, dynamic>{};

GetMySessionsMetaModel _$GetMySessionsMetaModelFromJson(
        Map<String, dynamic> json) =>
    GetMySessionsMetaModel()
      ..currentPage = (json['current_page'] as num?)?.toInt()
      ..lastPage = (json['last_page'] as num?)?.toInt()
      ..perPage = (json['per_page'] as num?)?.toInt()
      ..total = (json['total'] as num?)?.toInt();

Map<String, dynamic> _$GetMySessionsMetaModelToJson(
        GetMySessionsMetaModel instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'last_page': instance.lastPage,
      'per_page': instance.perPage,
      'total': instance.total,
    };
