// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UpdateQuestionsModel _$UpdateQuestionsModelFromJson(
        Map<String, dynamic> json) =>
    UpdateQuestionsModel()
      ..data = json['data'] == null
          ? null
          : UpdateQuestionDataModel.fromJson(
              json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$UpdateQuestionsModelToJson(
        UpdateQuestionsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

UpdateQuestionDataModel _$UpdateQuestionDataModelFromJson(
        Map<String, dynamic> json) =>
    UpdateQuestionDataModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..type = json['type'] as String?
      ..level = json['level'] as String?
      ..mark = (json['mark'] as num?)?.toInt()
      ..status = json['status'] as String?
      ..options = (json['options'] as List<dynamic>?)
          ?.map((e) =>
              UpdateQuestionOptionModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$UpdateQuestionDataModelToJson(
        UpdateQuestionDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'level': instance.level,
      'mark': instance.mark,
      'status': instance.status,
      'options': instance.options?.map((e) => e.toJson()).toList(),
    };

UpdateQuestionOptionModel _$UpdateQuestionOptionModelFromJson(
        Map<String, dynamic> json) =>
    UpdateQuestionOptionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..optionStatus = json['option_status'] as String?;

Map<String, dynamic> _$UpdateQuestionOptionModelToJson(
        UpdateQuestionOptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'option_status': instance.optionStatus,
    };
