// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_student_assignment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetStudentAssignmentModel _$GetStudentAssignmentModelFromJson(
        Map<String, dynamic> json) =>
    GetStudentAssignmentModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) =>
              GetStudentAssignmentDatum.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetStudentAssignmentModelToJson(
        GetStudentAssignmentModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetStudentAssignmentDatum _$GetStudentAssignmentDatumFromJson(
        Map<String, dynamic> json) =>
    GetStudentAssignmentDatum()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..text = json['text'] as String?
      ..deadline = json['deadline'] == null
          ? null
          : DateTime.parse(json['deadline'] as String)
      ..studenAssignment = (json['studen_assignment'] as List<dynamic>?)
          ?.map((e) => GetStudentAssignmentStudenAssignment.fromJson(
              e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetStudentAssignmentDatumToJson(
        GetStudentAssignmentDatum instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'text': instance.text,
      'deadline': instance.deadline?.toIso8601String(),
      'studen_assignment':
          instance.studenAssignment?.map((e) => e.toJson()).toList(),
    };

GetStudentAssignmentStudenAssignment
    _$GetStudentAssignmentStudenAssignmentFromJson(Map<String, dynamic> json) =>
        GetStudentAssignmentStudenAssignment()
          ..id = (json['id'] as num?)?.toInt()
          ..status = json['status'] as String?
          ..mark = (json['mark'] as num?)?.toInt()
          ..userId = (json['user_id'] as num?)?.toInt()
          ..fileType = json['file_type'] as String?
          ..file = json['file'] as String?
          ..voiceNote = json['voice_note'] as String?
          ..instructorNote = json['instructor_note']
          ..instructorVoiceNote = json['instructor_voice_note'];

Map<String, dynamic> _$GetStudentAssignmentStudenAssignmentToJson(
        GetStudentAssignmentStudenAssignment instance) =>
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
