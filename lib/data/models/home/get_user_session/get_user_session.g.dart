// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_user_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetUserSessionModel _$GetUserSessionModelFromJson(Map<String, dynamic> json) =>
    GetUserSessionModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) =>
              GetUserSessionDatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetUserSessionModelToJson(
        GetUserSessionModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetUserSessionDatumModel _$GetUserSessionDatumModelFromJson(
        Map<String, dynamic> json) =>
    GetUserSessionDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..instructor = json['instructor'] as String?
      ..user = json['user'] as String?
      ..meetingUrl = json['meeting_url'] as String?
      ..sessionDate = json['session_date'] == null
          ? null
          : DateTime.parse(json['session_date'] as String)
      ..sessionTime = json['session_time'] as String?
      ..sessionDatetime = json['session_datetime'] == null
          ? null
          : DateTime.parse(json['session_datetime'] as String)
      ..duration = json['duration'] as String?
      ..program = json['program'] as String?
      ..status = json['status'] as String?
      ..sessionAssignments = (json['session_assignments'] as List<dynamic>?)
          ?.map((e) =>
              GetUserSessionAssignmentModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetUserSessionDatumModelToJson(
        GetUserSessionDatumModel instance) =>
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
      'session_assignments':
          instance.sessionAssignments?.map((e) => e.toJson()).toList(),
    };

GetUserSessionAssignmentModel _$GetUserSessionAssignmentModelFromJson(
        Map<String, dynamic> json) =>
    GetUserSessionAssignmentModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..text = json['text'] as String?
      ..deadline = json['deadline'] == null
          ? null
          : DateTime.parse(json['deadline'] as String)
      ..studenAssignment = (json['studen_assignment'] as List<dynamic>?)
          ?.map((e) =>
              GetUserStudentAssignmentModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetUserSessionAssignmentModelToJson(
        GetUserSessionAssignmentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'text': instance.text,
      'deadline': instance.deadline?.toIso8601String(),
      'studen_assignment':
          instance.studenAssignment?.map((e) => e.toJson()).toList(),
    };

GetUserStudentAssignmentModel _$GetUserStudentAssignmentModelFromJson(
        Map<String, dynamic> json) =>
    GetUserStudentAssignmentModel()
      ..id = (json['id'] as num?)?.toInt()
      ..status = json['status'] as String?
      ..mark = json['mark'] as String?
      ..userId = json['user_id'] as String?
      ..fileType = json['file_type'] as String?
      ..file = json['file'] as String?
      ..voiceNote = json['voice_note'] as String?
      ..instructorNote = json['instructor_note']
      ..instructorVoiceNote = json['instructor_voice_note'];

Map<String, dynamic> _$GetUserStudentAssignmentModelToJson(
        GetUserStudentAssignmentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'mark': instance.mark,
      'user_id': instance.userId,
      'file_type': instance.fileType,
      'file': instance.file,
      'voice_note': instance.voiceNote,
      'instructor_note': instance.instructorNote,
      'instructor_voice_note': instance.instructorVoiceNote,
    };
