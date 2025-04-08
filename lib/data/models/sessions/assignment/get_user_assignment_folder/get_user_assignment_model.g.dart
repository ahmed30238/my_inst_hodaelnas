// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_user_assignment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetUserAssignmentModel _$GetUserAssignmentModelFromJson(
        Map<String, dynamic> json) =>
    GetUserAssignmentModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) =>
              GetUserAssignmentDatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetUserAssignmentModelToJson(
        GetUserAssignmentModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetUserAssignmentDatumModel _$GetUserAssignmentDatumModelFromJson(
        Map<String, dynamic> json) =>
    GetUserAssignmentDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..sessionAssignmentId = (json['session_assignment_id'] as num?)?.toInt()
      ..userId = (json['user_id'] as num?)?.toInt()
      ..status = json['status'] as String?
      ..mark = (json['mark'] as num?)?.toInt()
      ..fileType = json['file_type'] as String?
      ..file = json['file'] as String?
      ..voiceNote = json['voice_note'] as String?
      ..instructorNote = json['instructor_note'] as String?
      ..instructorVoiceNote = json['instructor_voice_note']
      ..tenantId = (json['tenant_id'] as num?)?.toInt()
      ..createdAt = json['created_at']
      ..updatedAt = json['updated_at'] == null
          ? null
          : DateTime.parse(json['updated_at'] as String);

Map<String, dynamic> _$GetUserAssignmentDatumModelToJson(
        GetUserAssignmentDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'session_assignment_id': instance.sessionAssignmentId,
      'user_id': instance.userId,
      'status': instance.status,
      'mark': instance.mark,
      'file_type': instance.fileType,
      'file': instance.file,
      'voice_note': instance.voiceNote,
      'instructor_note': instance.instructorNote,
      'instructor_voice_note': instance.instructorVoiceNote,
      'tenant_id': instance.tenantId,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt?.toIso8601String(),
    };
