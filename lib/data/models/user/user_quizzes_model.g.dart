// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_quizzes_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetQuizzesTapsModel _$GetQuizzesTapsModelFromJson(Map<String, dynamic> json) =>
    GetQuizzesTapsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map(
            (e) => GetQuizzesTapsDatumModel.fromJson(e as Map<String, dynamic>),
          )
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?
      ..meta = json['meta'] == null
          ? null
          : MetaModel.fromJson(json['meta'] as Map<String, dynamic>)
      ..links = json['links'] == null
          ? null
          : LinksModel.fromJson(json['links'] as Map<String, dynamic>);

Map<String, dynamic> _$GetQuizzesTapsModelToJson(
  GetQuizzesTapsModel instance,
) => <String, dynamic>{
  'data': instance.data?.map((e) => e.toJson()).toList(),
  'status': instance.status,
  'message': instance.message,
  'meta': instance.meta?.toJson(),
  'links': instance.links?.toJson(),
};

GetQuizzesTapsDatumModel _$GetQuizzesTapsDatumModelFromJson(
  Map<String, dynamic> json,
) => GetQuizzesTapsDatumModel()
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
      ?.map(
        (e) => GetQuizzesTapsQuestionModel.fromJson(e as Map<String, dynamic>),
      )
      .toList()
  ..userAnswer = json['user_answer'] == null
      ? null
      : GetQuizzesTapsUserAnswerModel.fromJson(
          json['user_answer'] as Map<String, dynamic>,
        )
  ..deadline = json['deadline'] == null
      ? null
      : DateTime.parse(json['deadline'] as String);

Map<String, dynamic> _$GetQuizzesTapsDatumModelToJson(
  GetQuizzesTapsDatumModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'level': instance.level,
  'title': instance.title,
  'number_of_questions': instance.numberOfQuestions,
  'created_at': instance.createdAt?.toIso8601String(),
  'program_id': instance.programId,
  'instructor_id': instance.instructorId,
  'questions': instance.questions?.map((e) => e.toJson()).toList(),
  'user_answer': instance.userAnswer?.toJson(),
  'deadline': instance.deadline?.toIso8601String(),
};

GetQuizzesTapsQuestionModel _$GetQuizzesTapsQuestionModelFromJson(
  Map<String, dynamic> json,
) => GetQuizzesTapsQuestionModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..type = json['type'] as String?
  ..level = json['level'] as String?
  ..mark = json['mark'] as String?
  ..status = json['status'] as String?
  ..options = (json['options'] as List<dynamic>?)
      ?.map(
        (e) => GetQuizzesTapsOptionModel.fromJson(e as Map<String, dynamic>),
      )
      .toList();

Map<String, dynamic> _$GetQuizzesTapsQuestionModelToJson(
  GetQuizzesTapsQuestionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'type': instance.type,
  'level': instance.level,
  'mark': instance.mark,
  'status': instance.status,
  'options': instance.options?.map((e) => e.toJson()).toList(),
};

GetQuizzesTapsOptionModel _$GetQuizzesTapsOptionModelFromJson(
  Map<String, dynamic> json,
) => GetQuizzesTapsOptionModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..optionStatus = json['option_status'] as String?;

Map<String, dynamic> _$GetQuizzesTapsOptionModelToJson(
  GetQuizzesTapsOptionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'option_status': instance.optionStatus,
};

GetQuizzesTapsUserAnswerModel _$GetQuizzesTapsUserAnswerModelFromJson(
  Map<String, dynamic> json,
) => GetQuizzesTapsUserAnswerModel()
  ..status = json['status'] as String?
  ..totalMark = json['total_mark'] as String?
  ..fullMark = json['full_mark'] as String?
  ..questionAnswer = json['question_answer'] as List<dynamic>?;

Map<String, dynamic> _$GetQuizzesTapsUserAnswerModelToJson(
  GetQuizzesTapsUserAnswerModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'total_mark': instance.totalMark,
  'full_mark': instance.fullMark,
  'question_answer': instance.questionAnswer,
};
