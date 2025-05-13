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
      ..title = json['title'] as String?
      ..text = json['text'] as String?
      ..deadline = json['deadline'] == null
          ? null
          : DateTime.parse(json['deadline'] as String)
      ..status = json['status'] as String?
      ..numberOfUsers = (json['number_of_users'] as num?)?.toInt()
      ..userName = json['user_name'] as String?;

Map<String, dynamic> _$GetUserAssignmentDatumModelToJson(
        GetUserAssignmentDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'text': instance.text,
      'deadline': instance.deadline?.toIso8601String(),
      'status': instance.status,
      'number_of_users': instance.numberOfUsers,
      'user_name': instance.userName,
    };
