// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_quiz_users_answers_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetQuizUsersAnswersModel _$GetQuizUsersAnswersModelFromJson(
        Map<String, dynamic> json) =>
    GetQuizUsersAnswersModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) =>
              GetQuizUsersAnswersDatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetQuizUsersAnswersModelToJson(
        GetQuizUsersAnswersModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetQuizUsersAnswersDatumModel _$GetQuizUsersAnswersDatumModelFromJson(
        Map<String, dynamic> json) =>
    GetQuizUsersAnswersDatumModel()
      ..quizId = (json['quiz_id'] as num?)?.toInt()
      ..title = json['title']
      ..level = json['level'] as String?
      ..numberOfQuestions = json['number_of_questions'] as String?
      ..programId = (json['program_id'] as num?)?.toInt()
      ..instructorId = (json['instructor_id'] as num?)?.toInt()
      ..questions = (json['questions'] as List<dynamic>?)
          ?.map((e) => GetQuizUsersAnswersQuestionModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..answers = (json['answers'] as List<dynamic>?)
          ?.map((e) => GetQuizUsersAnswersAnswerModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..user = json['user'] == null
          ? null
          : GetQuizUsersAnswersUserModel.fromJson(
              json['user'] as Map<String, dynamic>);

Map<String, dynamic> _$GetQuizUsersAnswersDatumModelToJson(
        GetQuizUsersAnswersDatumModel instance) =>
    <String, dynamic>{
      'quiz_id': instance.quizId,
      'title': instance.title,
      'level': instance.level,
      'number_of_questions': instance.numberOfQuestions,
      'program_id': instance.programId,
      'instructor_id': instance.instructorId,
      'questions': instance.questions?.map((e) => e.toJson()).toList(),
      'answers': instance.answers?.map((e) => e.toJson()).toList(),
      'user': instance.user?.toJson(),
    };

GetQuizUsersAnswersAnswerModel _$GetQuizUsersAnswersAnswerModelFromJson(
        Map<String, dynamic> json) =>
    GetQuizUsersAnswersAnswerModel()
      ..id = (json['id'] as num?)?.toInt()
      ..mark = json['mark'] as String?
      ..questionId = json['question_id'] as String?
      ..questionOptionId = json['question_option_id'] as String?
      ..answer = json['answer'] as String?;

Map<String, dynamic> _$GetQuizUsersAnswersAnswerModelToJson(
        GetQuizUsersAnswersAnswerModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'mark': instance.mark,
      'question_id': instance.questionId,
      'question_option_id': instance.questionOptionId,
      'answer': instance.answer,
    };

GetQuizUsersAnswersQuestionModel _$GetQuizUsersAnswersQuestionModelFromJson(
        Map<String, dynamic> json) =>
    GetQuizUsersAnswersQuestionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..type = json['type'] as String?
      ..level = json['level'] as String?
      ..mark = json['mark'] as String?
      ..status = json['status'] as String?
      ..options = (json['options'] as List<dynamic>?)
          ?.map((e) => GetQuizUsersAnswersOptionModel.fromJson(
              e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetQuizUsersAnswersQuestionModelToJson(
        GetQuizUsersAnswersQuestionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'level': instance.level,
      'mark': instance.mark,
      'status': instance.status,
      'options': instance.options?.map((e) => e.toJson()).toList(),
    };

GetQuizUsersAnswersOptionModel _$GetQuizUsersAnswersOptionModelFromJson(
        Map<String, dynamic> json) =>
    GetQuizUsersAnswersOptionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..optionStatus = json['option_status'] as String?;

Map<String, dynamic> _$GetQuizUsersAnswersOptionModelToJson(
        GetQuizUsersAnswersOptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'option_status': instance.optionStatus,
    };

GetQuizUsersAnswersUserModel _$GetQuizUsersAnswersUserModelFromJson(
        Map<String, dynamic> json) =>
    GetQuizUsersAnswersUserModel()
      ..userId = json['user_id'] as String?
      ..name = json['name'] as String?
      ..image = json['image'] as String?;

Map<String, dynamic> _$GetQuizUsersAnswersUserModelToJson(
        GetQuizUsersAnswersUserModel instance) =>
    <String, dynamic>{
      'user_id': instance.userId,
      'name': instance.name,
      'image': instance.image,
    };
