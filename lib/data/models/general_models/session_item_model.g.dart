// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GeneralSessionItemModel _$GeneralSessionItemModelFromJson(
  Map<String, dynamic> json,
) => GeneralSessionItemModel()
  ..id = (json['id'] as num?)?.toInt()
  ..instructor = json['instructor'] as String?
  ..instructorId = customInt(json['instructor_id'])
  ..users = (json['users'] as List<dynamic>?)
      ?.map(
        (e) =>
            GeneralSessionsListUsersModel.fromJson(e as Map<String, dynamic>),
      )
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
  ..duration = customInt(json['duration'])
  ..studentJoinTime = json['student_join_time'] == null
      ? null
      : DateTime.parse(json['student_join_time'] as String)
  ..instructorJoinTime = json['instructor_join_time'] == null
      ? null
      : DateTime.parse(json['instructor_join_time'] as String)
  ..programTitle = json['program_title'] as String?
  ..programId = customInt(json['program_id'])
  ..status = json['status'] == null
      ? null
      : GeneralStatusModel.fromJson(json['status'] as Map<String, dynamic>);

Map<String, dynamic> _$GeneralSessionItemModelToJson(
  GeneralSessionItemModel instance,
) => <String, dynamic>{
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
