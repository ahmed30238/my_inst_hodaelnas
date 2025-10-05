// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_session_assignments_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetSessionAssignmentsModel _$GetSessionAssignmentsModelFromJson(
  Map<String, dynamic> json,
) => GetSessionAssignmentsModel()
  ..data = (json['data'] as List<dynamic>?)
      ?.map(
        (e) =>
            GetSessionAssignmentsDatumModel.fromJson(e as Map<String, dynamic>),
      )
      .toList()
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?;

Map<String, dynamic> _$GetSessionAssignmentsModelToJson(
  GetSessionAssignmentsModel instance,
) => <String, dynamic>{
  'data': instance.data?.map((e) => e.toJson()).toList(),
  'status': instance.status,
  'message': instance.message,
};

GetSessionAssignmentsDatumModel _$GetSessionAssignmentsDatumModelFromJson(
  Map<String, dynamic> json,
) => GetSessionAssignmentsDatumModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..text = json['text'] as String?
  ..deadline = json['deadline'] == null
      ? null
      : DateTime.parse(json['deadline'] as String)
  ..studenAssignment = (json['studen_assignment'] as List<dynamic>?)
      ?.map(
        (e) => GetSessionAssignmentsStudentAssignmentModel.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList();

Map<String, dynamic> _$GetSessionAssignmentsDatumModelToJson(
  GetSessionAssignmentsDatumModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'text': instance.text,
  'deadline': instance.deadline?.toIso8601String(),
  'studen_assignment': instance.studenAssignment
      ?.map((e) => e.toJson())
      .toList(),
};

GetSessionAssignmentsStudentAssignmentModel
_$GetSessionAssignmentsStudentAssignmentModelFromJson(
  Map<String, dynamic> json,
) => GetSessionAssignmentsStudentAssignmentModel()
  ..id = (json['id'] as num?)?.toInt()
  ..status = json['status'] as String?
  ..mark = json['mark'] as String?
  ..userId = json['user_id'] as String?
  ..fileType = json['file_type'] as String?
  ..file = json['file'] as String?
  ..voiceNote = json['voice_note'] as String?
  ..instructorNote = json['instructor_note'] as String?
  ..instructorVoiceNote = json['instructor_voice_note'] as String?;

Map<String, dynamic> _$GetSessionAssignmentsStudentAssignmentModelToJson(
  GetSessionAssignmentsStudentAssignmentModel instance,
) => <String, dynamic>{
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
