// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'change_question_status_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChangeQuestionStatusModel _$ChangeQuestionStatusModelFromJson(
        Map<String, dynamic> json) =>
    ChangeQuestionStatusModel()
      ..data = json['data'] == null
          ? null
          : ChangeQuestionDataModel.fromJson(
              json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$ChangeQuestionStatusModelToJson(
        ChangeQuestionStatusModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

ChangeQuestionDataModel _$ChangeQuestionDataModelFromJson(
        Map<String, dynamic> json) =>
    ChangeQuestionDataModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..type = json['type'] as String?
      ..level = json['level'] as String?
      ..mark = (json['mark'] as num?)?.toInt()
      ..status = json['status'] as String?
      ..options = (json['options'] as List<dynamic>?)
          ?.map((e) => ChangeQuestionStatusOptionModel.fromJson(
              e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$ChangeQuestionDataModelToJson(
        ChangeQuestionDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'level': instance.level,
      'mark': instance.mark,
      'status': instance.status,
      'options': instance.options?.map((e) => e.toJson()).toList(),
    };

ChangeQuestionStatusOptionModel _$ChangeQuestionStatusOptionModelFromJson(
        Map<String, dynamic> json) =>
    ChangeQuestionStatusOptionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..optionStatus = json['option_status'] as String?;

Map<String, dynamic> _$ChangeQuestionStatusOptionModelToJson(
        ChangeQuestionStatusOptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'option_status': instance.optionStatus,
    };
