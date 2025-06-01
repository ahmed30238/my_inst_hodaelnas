// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_quizzes_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetUserQuizzesModel _$GetUserQuizzesModelFromJson(Map<String, dynamic> json) =>
    GetUserQuizzesModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => GetUserQuizzesDatum.fromJson(e as Map<String, dynamic>))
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

GetUserQuizzesDatum _$GetUserQuizzesDatumFromJson(Map<String, dynamic> json) =>
    GetUserQuizzesDatum()
      ..id = (json['id'] as num?)?.toInt()
      ..level = json['level'] as String?
      ..numberOfQuestions = json['number_of_questions'] as String?
      ..programId = (json['program_id'] as num?)?.toInt()
      ..instructorId = (json['instructor_id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..questions = (json['questions'] as List<dynamic>?)
          ?.map(
              (e) => GetUserQuizzesQuestion.fromJson(e as Map<String, dynamic>))
          .toList()
      ..userAnswer = json['user_answer'] == null
          ? null
          : GetUserQuizzesUserAnswer.fromJson(
              json['user_answer'] as Map<String, dynamic>);

Map<String, dynamic> _$GetUserQuizzesDatumToJson(
        GetUserQuizzesDatum instance) =>
    <String, dynamic>{
      'id': instance.id,
      'level': instance.level,
      'number_of_questions': instance.numberOfQuestions,
      'program_id': instance.programId,
      'instructor_id': instance.instructorId,
      'title': instance.title,
      'questions': instance.questions?.map((e) => e.toJson()).toList(),
      'user_answer': instance.userAnswer?.toJson(),
    };

GetUserQuizzesQuestion _$GetUserQuizzesQuestionFromJson(
        Map<String, dynamic> json) =>
    GetUserQuizzesQuestion()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..type = json['type'] as String?
      ..level = json['level'] as String?
      ..mark = (json['mark'] as num?)?.toInt()
      ..status = json['status'] as String?
      ..options = (json['options'] as List<dynamic>?)
          ?.map((e) => GetUserQuizzesOption.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetUserQuizzesQuestionToJson(
        GetUserQuizzesQuestion instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'level': instance.level,
      'mark': instance.mark,
      'status': instance.status,
      'options': instance.options?.map((e) => e.toJson()).toList(),
    };

GetUserQuizzesOption _$GetUserQuizzesOptionFromJson(
        Map<String, dynamic> json) =>
    GetUserQuizzesOption()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..optionStatus = json['option_status'] as String?;

Map<String, dynamic> _$GetUserQuizzesOptionToJson(
        GetUserQuizzesOption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'option_status': instance.optionStatus,
    };

GetUserQuizzesUserAnswer _$GetUserQuizzesUserAnswerFromJson(
        Map<String, dynamic> json) =>
    GetUserQuizzesUserAnswer()
      ..totalMark = (json['total_mark'] as num?)?.toInt()
      ..fullMark = (json['full_mark'] as num?)?.toInt()
      ..questionAnswer = (json['question_answer'] as List<dynamic>?)
          ?.map((e) =>
              GetUserQuizzesQuestionAnswer.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetUserQuizzesUserAnswerToJson(
        GetUserQuizzesUserAnswer instance) =>
    <String, dynamic>{
      'total_mark': instance.totalMark,
      'full_mark': instance.fullMark,
      'question_answer':
          instance.questionAnswer?.map((e) => e.toJson()).toList(),
    };

GetUserQuizzesQuestionAnswer _$GetUserQuizzesQuestionAnswerFromJson(
        Map<String, dynamic> json) =>
    GetUserQuizzesQuestionAnswer()
      ..id = (json['id'] as num?)?.toInt()
      ..mark = (json['mark'] as num?)?.toInt()
      ..questionId = (json['question_id'] as num?)?.toInt()
      ..questionOptionId = (json['question_option_id'] as num?)?.toInt()
      ..text = json['text'] as String?;

Map<String, dynamic> _$GetUserQuizzesQuestionAnswerToJson(
        GetUserQuizzesQuestionAnswer instance) =>
    <String, dynamic>{
      'id': instance.id,
      'mark': instance.mark,
      'question_id': instance.questionId,
      'question_option_id': instance.questionOptionId,
      'text': instance.text,
    };
