// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_quizzes_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetUserQuizzesModel _$GetUserQuizzesModelFromJson(Map<String, dynamic> json) =>
    GetUserQuizzesModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => DatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetUserQuizzesModelToJson(
        GetUserQuizzesModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

DatumModel _$DatumModelFromJson(Map<String, dynamic> json) => DatumModel()
  ..id = (json['id'] as num?)?.toInt()
  ..level = json['level'] as String?
  ..title = json['title'] as String?
  ..numberOfQuestions = json['number_of_questions'] as String?
  ..createdAt = json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String)
  ..programId = (json['program_id'] as num?)?.toInt()
  ..instructorId = (json['instructor_id'] as num?)?.toInt()
  ..questions = (json['questions'] as List<dynamic>?)
      ?.map((e) => QuestionModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..userAnswer = json['user_answer'] == null
      ? null
      : UserAnswerModel.fromJson(json['user_answer'] as Map<String, dynamic>);

Map<String, dynamic> _$DatumModelToJson(DatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'level': instance.level,
      'title': instance.title,
      'number_of_questions': instance.numberOfQuestions,
      'created_at': instance.createdAt?.toIso8601String(),
      'program_id': instance.programId,
      'instructor_id': instance.instructorId,
      'questions': instance.questions?.map((e) => e.toJson()).toList(),
      'user_answer': instance.userAnswer?.toJson(),
    };

QuestionModel _$QuestionModelFromJson(Map<String, dynamic> json) =>
    QuestionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..type = json['type'] as String?
      ..level = json['level'] as String?
      ..mark = json['mark'] as String?
      ..status = json['status'] as String?
      ..options = (json['options'] as List<dynamic>?)
          ?.map((e) => OptionModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$QuestionModelToJson(QuestionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'level': instance.level,
      'mark': instance.mark,
      'status': instance.status,
      'options': instance.options?.map((e) => e.toJson()).toList(),
    };

OptionModel _$OptionModelFromJson(Map<String, dynamic> json) => OptionModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..optionStatus = json['option_status'] as String?;

Map<String, dynamic> _$OptionModelToJson(OptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'option_status': instance.optionStatus,
    };

UserAnswerModel _$UserAnswerModelFromJson(Map<String, dynamic> json) =>
    UserAnswerModel()
      ..status = json['status'] as String?
      ..totalMark = json['total_mark'] as String?
      ..fullMark = json['full_mark'] as String?
      ..questionAnswer = json['question_answer'] as List<dynamic>?;

Map<String, dynamic> _$UserAnswerModelToJson(UserAnswerModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'total_mark': instance.totalMark,
      'full_mark': instance.fullMark,
      'question_answer': instance.questionAnswer,
    };
