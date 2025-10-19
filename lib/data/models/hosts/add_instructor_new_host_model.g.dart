// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_instructor_new_host_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AddInstructorNewHostModel _$AddInstructorNewHostModelFromJson(
  Map<String, dynamic> json,
) => AddInstructorNewHostModel()
  ..data = json['data']
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?;

Map<String, dynamic> _$AddInstructorNewHostModelToJson(
  AddInstructorNewHostModel instance,
) => <String, dynamic>{
  'data': instance.data,
  'status': instance.status,
  'message': instance.message,
};
