// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_quiz_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostQuizModel _$PostQuizModelFromJson(Map<String, dynamic> json) =>
    PostQuizModel()
      ..data = json['data'] == null
          ? null
          : PostQuizDataModel.fromJson(json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$PostQuizModelToJson(PostQuizModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

PostQuizDataModel _$PostQuizDataModelFromJson(Map<String, dynamic> json) =>
    PostQuizDataModel()
      ..title = json['title'] as String?
      ..deadline = json['deadline'] as String?
      ..id = (json['id'] as num?)?.toInt()
      ..level = json['level'] as String?
      ..numberOfQuestions = (json['number_of_questions'] as num?)?.toInt()
      ..programId = (json['program_id'] as num?)?.toInt()
      ..instructorId = (json['instructor_id'] as num?)?.toInt()
      ..questions = (json['questions'] as List<dynamic>?)
          ?.map(
              (e) => PostQuizQuestionModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$PostQuizDataModelToJson(PostQuizDataModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'deadline': instance.deadline,
      'id': instance.id,
      'level': instance.level,
      'number_of_questions': instance.numberOfQuestions,
      'program_id': instance.programId,
      'instructor_id': instance.instructorId,
      'questions': instance.questions?.map((e) => e.toJson()).toList(),
    };

PostQuizQuestionModel _$PostQuizQuestionModelFromJson(
        Map<String, dynamic> json) =>
    PostQuizQuestionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..type = json['type'] as String?
      ..level = json['level'] as String?
      ..mark = (json['mark'] as num?)?.toInt()
      ..status = json['status'] as String?
      ..options = (json['options'] as List<dynamic>?)
          ?.map((e) => PostQuizOptionModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$PostQuizQuestionModelToJson(
        PostQuizQuestionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'level': instance.level,
      'mark': instance.mark,
      'status': instance.status,
      'options': instance.options?.map((e) => e.toJson()).toList(),
    };

PostQuizOptionModel _$PostQuizOptionModelFromJson(Map<String, dynamic> json) =>
    PostQuizOptionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..optionStatus = json['option_status'] as String?;

Map<String, dynamic> _$PostQuizOptionModelToJson(
        PostQuizOptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'option_status': instance.optionStatus,
    };
