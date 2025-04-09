// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'correct_user_assignment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CorrectUserAssignmentModel _$CorrectUserAssignmentModelFromJson(
        Map<String, dynamic> json) =>
    CorrectUserAssignmentModel()
      ..data = json['data']
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$CorrectUserAssignmentModelToJson(
        CorrectUserAssignmentModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'status': instance.status,
      'message': instance.message,
    };
