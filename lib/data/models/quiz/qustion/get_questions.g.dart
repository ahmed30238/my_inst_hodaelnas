// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_questions.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetQuestionsModel _$GetQuestionsModelFromJson(Map<String, dynamic> json) =>
    GetQuestionsModel()
      ..data = json['data'] == null
          ? null
          : GetQuestionsDataModel.fromJson(json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetQuestionsModelToJson(GetQuestionsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

GetQuestionsDataModel _$GetQuestionsDataModelFromJson(
        Map<String, dynamic> json) =>
    GetQuestionsDataModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..type = json['type'] as String?
      ..level = json['level'] as String?
      ..mark = (json['mark'] as num?)?.toInt()
      ..status = json['status'] as String?
      ..options = (json['options'] as List<dynamic>?)
          ?.map((e) => QuestionOptionModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetQuestionsDataModelToJson(
        GetQuestionsDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'level': instance.level,
      'mark': instance.mark,
      'status': instance.status,
      'options': instance.options?.map((e) => e.toJson()).toList(),
    };

QuestionOptionModel _$QuestionOptionModelFromJson(Map<String, dynamic> json) =>
    QuestionOptionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..optionStatus = json['option_status'] as String?;

Map<String, dynamic> _$QuestionOptionModelToJson(
        QuestionOptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'option_status': instance.optionStatus,
    };
