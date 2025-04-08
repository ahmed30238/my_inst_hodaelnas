// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'regenerate_quiz_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RegenerateQuizModel _$RegenerateQuizModelFromJson(Map<String, dynamic> json) =>
    RegenerateQuizModel()
      ..data = json['data'] == null
          ? null
          : RegenerateQuizDataModel.fromJson(
              json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$RegenerateQuizModelToJson(
        RegenerateQuizModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

RegenerateQuizDataModel _$RegenerateQuizDataModelFromJson(
        Map<String, dynamic> json) =>
    RegenerateQuizDataModel()
      ..id = (json['id'] as num?)?.toInt()
      ..level = json['level'] as String?
      ..numberOfQuestions = json['number_of_questions'] as String?
      ..programId = (json['program_id'] as num?)?.toInt()
      ..instructorId = (json['instructor_id'] as num?)?.toInt()
      ..questions = (json['questions'] as List<dynamic>?)
          ?.map((e) =>
              RegenerateQuizQuestionModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$RegenerateQuizDataModelToJson(
        RegenerateQuizDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'level': instance.level,
      'number_of_questions': instance.numberOfQuestions,
      'program_id': instance.programId,
      'instructor_id': instance.instructorId,
      'questions': instance.questions?.map((e) => e.toJson()).toList(),
    };

RegenerateQuizQuestionModel _$RegenerateQuizQuestionModelFromJson(
        Map<String, dynamic> json) =>
    RegenerateQuizQuestionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..type = json['type'] as String?
      ..level = json['level'] as String?
      ..mark = (json['mark'] as num?)?.toInt()
      ..status = json['status'] as String?
      ..options = (json['options'] as List<dynamic>?)
          ?.map((e) =>
              RegenearteQuizOptionModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$RegenerateQuizQuestionModelToJson(
        RegenerateQuizQuestionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'level': instance.level,
      'mark': instance.mark,
      'status': instance.status,
      'options': instance.options?.map((e) => e.toJson()).toList(),
    };

RegenearteQuizOptionModel _$RegenearteQuizOptionModelFromJson(
        Map<String, dynamic> json) =>
    RegenearteQuizOptionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..optionStatus = json['option_status'] as String?;

Map<String, dynamic> _$RegenearteQuizOptionModelToJson(
        RegenearteQuizOptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'option_status': instance.optionStatus,
    };
