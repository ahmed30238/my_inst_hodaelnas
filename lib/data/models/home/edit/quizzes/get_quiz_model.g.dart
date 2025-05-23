// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_quiz_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetQuizModel _$GetQuizModelFromJson(Map<String, dynamic> json) => GetQuizModel()
  ..data = json['data'] == null
      ? null
      : GetQuizDataModel.fromJson(json['data'] as Map<String, dynamic>)
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?;

Map<String, dynamic> _$GetQuizModelToJson(GetQuizModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

GetQuizDataModel _$GetQuizDataModelFromJson(Map<String, dynamic> json) =>
    GetQuizDataModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..level = json['level'] as String?
      ..numberOfQuestions = json['number_of_questions'] as String?
      ..programId = (json['program_id'] as num?)?.toInt()
      ..instructorId = (json['instructor_id'] as num?)?.toInt()
      ..questions = (json['questions'] as List<dynamic>?)
          ?.map((e) => GetQuizQuestionModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..deadline = json['deadline'] as String?;

Map<String, dynamic> _$GetQuizDataModelToJson(GetQuizDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'level': instance.level,
      'number_of_questions': instance.numberOfQuestions,
      'program_id': instance.programId,
      'instructor_id': instance.instructorId,
      'questions': instance.questions?.map((e) => e.toJson()).toList(),
      'deadline': instance.deadline,
    };

GetQuizQuestionModel _$GetQuizQuestionModelFromJson(
        Map<String, dynamic> json) =>
    GetQuizQuestionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..type = json['type'] as String?
      ..level = json['level'] as String?
      ..mark = json['mark'] as String?
      ..status = json['status'] as String?
      ..options = (json['options'] as List<dynamic>?)
          ?.map((e) => GetQuizOptionModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetQuizQuestionModelToJson(
        GetQuizQuestionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'level': instance.level,
      'mark': instance.mark,
      'status': instance.status,
      'options': instance.options?.map((e) => e.toJson()).toList(),
    };

GetQuizOptionModel _$GetQuizOptionModelFromJson(Map<String, dynamic> json) =>
    GetQuizOptionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..optionStatus = json['option_status'] as String?;

Map<String, dynamic> _$GetQuizOptionModelToJson(GetQuizOptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'option_status': instance.optionStatus,
    };
