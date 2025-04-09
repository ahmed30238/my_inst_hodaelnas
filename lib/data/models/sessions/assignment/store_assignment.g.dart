// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'store_assignment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostSessionAssignmentModel _$PostSessionAssignmentModelFromJson(
        Map<String, dynamic> json) =>
    PostSessionAssignmentModel()
      ..data = json['data'] == null
          ? null
          : PostSessionAssignmentDataModel.fromJson(
              json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$PostSessionAssignmentModelToJson(
        PostSessionAssignmentModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

PostSessionAssignmentDataModel _$PostSessionAssignmentDataModelFromJson(
        Map<String, dynamic> json) =>
    PostSessionAssignmentDataModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..text = json['text'] as String?
      ..deadline = json['deadline'] == null
          ? null
          : DateTime.parse(json['deadline'] as String);

Map<String, dynamic> _$PostSessionAssignmentDataModelToJson(
        PostSessionAssignmentDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'text': instance.text,
      'deadline': instance.deadline?.toIso8601String(),
    };
