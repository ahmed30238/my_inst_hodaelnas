// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignments_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GeneralAssignmentsListModel _$GeneralAssignmentsListModelFromJson(
  Map<String, dynamic> json,
) => GeneralAssignmentsListModel()
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?
  ..meta = json['meta'] == null
      ? null
      : GeneralMetaModel.fromJson(json['meta'] as Map<String, dynamic>)
  ..links = json['links'] == null
      ? null
      : GeneralLinksModel.fromJson(json['links'] as Map<String, dynamic>)
  ..data = (json['data'] as List<dynamic>?)
      ?.map(
        (e) => GeneralAssignmentsListDatum.fromJson(e as Map<String, dynamic>),
      )
      .toList();

Map<String, dynamic> _$GeneralAssignmentsListModelToJson(
  GeneralAssignmentsListModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'meta': instance.meta?.toJson(),
  'links': instance.links?.toJson(),
  'data': instance.data?.map((e) => e.toJson()).toList(),
};

GeneralAssignmentsListDatum _$GeneralAssignmentsListDatumFromJson(
  Map<String, dynamic> json,
) => GeneralAssignmentsListDatum()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..text = json['text'] as String?
  ..deadline = json['deadline'] == null
      ? null
      : DateTime.parse(json['deadline'] as String)
  ..studenAssignment = (json['studen_assignment'] as List<dynamic>?)
      ?.map(
        (e) => GeneralAssignmentsListStudentAssignment.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList();

Map<String, dynamic> _$GeneralAssignmentsListDatumToJson(
  GeneralAssignmentsListDatum instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'text': instance.text,
  'deadline': instance.deadline?.toIso8601String(),
  'studen_assignment': instance.studenAssignment
      ?.map((e) => e.toJson())
      .toList(),
};

GeneralAssignmentsListStudentAssignment
_$GeneralAssignmentsListStudentAssignmentFromJson(Map<String, dynamic> json) =>
    GeneralAssignmentsListStudentAssignment()
      ..id = (json['id'] as num?)?.toInt()
      ..status = json['status'] as String?
      ..mark = json['mark'] as String?
      ..userId = json['user_id'] as String?
      ..fileType = json['file_type'] as String?
      ..file = json['file'] as String?
      ..voiceNote = json['voice_note'] as String?
      ..instructorNote = json['instructor_note'] as String?
      ..instructorVoiceNote = json['instructor_voice_note'] as String?;

Map<String, dynamic> _$GeneralAssignmentsListStudentAssignmentToJson(
  GeneralAssignmentsListStudentAssignment instance,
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
