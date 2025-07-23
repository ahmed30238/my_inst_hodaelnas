// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_assignment_details.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAssignmentDetailsModel _$GetAssignmentDetailsModelFromJson(
        Map<String, dynamic> json) =>
    GetAssignmentDetailsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => GetAssignmentDetailsDatumModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetAssignmentDetailsModelToJson(
        GetAssignmentDetailsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetAssignmentDetailsDatumModel _$GetAssignmentDetailsDatumModelFromJson(
        Map<String, dynamic> json) =>
    GetAssignmentDetailsDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..text = json['text'] as String?
      ..deadline = json['deadline'] == null
          ? null
          : DateTime.parse(json['deadline'] as String)
      ..user = json['user'] as String?
      ..userImage = json['user_image'] as String?
      ..mark = json['mark'] as String?
      ..fileType = json['file_type'] as String?
      ..file = json['file'] as String?
      ..answer = json['answer'] as String?
      ..voiceNote = json['voice_note'] as String?
      ..instructorNote = json['instructor_note']
      ..instructorVoiceNote = json['instructor_voice_note']
      ..createdAt = json['created_at'];

Map<String, dynamic> _$GetAssignmentDetailsDatumModelToJson(
        GetAssignmentDetailsDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'text': instance.text,
      'deadline': instance.deadline?.toIso8601String(),
      'user': instance.user,
      'user_image': instance.userImage,
      'mark': instance.mark,
      'file_type': instance.fileType,
      'file': instance.file,
      'answer': instance.answer,
      'voice_note': instance.voiceNote,
      'instructor_note': instance.instructorNote,
      'instructor_voice_note': instance.instructorVoiceNote,
      'created_at': instance.createdAt,
    };
