// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_program_question_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetProgramQuestionsModel _$GetProgramQuestionsModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramQuestionsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) =>
              GetProgramQuestionDatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetProgramQuestionsModelToJson(
        GetProgramQuestionsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetProgramQuestionDatumModel _$GetProgramQuestionDatumModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramQuestionDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..type = json['type'] as String?
      ..level = json['level'] as String?
      ..mark = (json['mark'] as num?)?.toInt()
      ..status = json['status'] as String?
      ..options = (json['options'] as List<dynamic>?)
          ?.map((e) =>
              GetProgramQuestionOptionModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetProgramQuestionDatumModelToJson(
        GetProgramQuestionDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'level': instance.level,
      'mark': instance.mark,
      'status': instance.status,
      'options': instance.options?.map((e) => e.toJson()).toList(),
    };

GetProgramQuestionOptionModel _$GetProgramQuestionOptionModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramQuestionOptionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..optionStatus = json['option_status'] as String?;

Map<String, dynamic> _$GetProgramQuestionOptionModelToJson(
        GetProgramQuestionOptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'option_status': instance.optionStatus,
    };
