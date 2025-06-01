// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_session_assignments_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetSessionAssignmentsModel _$GetSessionAssignmentsModelFromJson(
        Map<String, dynamic> json) =>
    GetSessionAssignmentsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => GetSessionAssignmentsDatumModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetSessionAssignmentsModelToJson(
        GetSessionAssignmentsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetSessionAssignmentsDatumModel _$GetSessionAssignmentsDatumModelFromJson(
        Map<String, dynamic> json) =>
    GetSessionAssignmentsDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..text = json['text'] as String?
      ..deadline = json['deadline'] == null
          ? null
          : DateTime.parse(json['deadline'] as String);

Map<String, dynamic> _$GetSessionAssignmentsDatumModelToJson(
        GetSessionAssignmentsDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'text': instance.text,
      'deadline': instance.deadline?.toIso8601String(),
    };
