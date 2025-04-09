// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'show_session_assignment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetSessionAssignmentModel _$GetSessionAssignmentModelFromJson(
        Map<String, dynamic> json) =>
    GetSessionAssignmentModel()
      ..data = json['data'] == null
          ? null
          : GetSessionAssignmentDataModel.fromJson(
              json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetSessionAssignmentModelToJson(
        GetSessionAssignmentModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

GetSessionAssignmentDataModel _$GetSessionAssignmentDataModelFromJson(
        Map<String, dynamic> json) =>
    GetSessionAssignmentDataModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..text = json['text'] as String?
      ..deadline = json['deadline'] == null
          ? null
          : DateTime.parse(json['deadline'] as String);

Map<String, dynamic> _$GetSessionAssignmentDataModelToJson(
        GetSessionAssignmentDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'text': instance.text,
      'deadline': instance.deadline?.toIso8601String(),
    };
