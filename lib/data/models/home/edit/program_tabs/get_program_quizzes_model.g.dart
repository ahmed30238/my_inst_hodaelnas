// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_program_quizzes_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetProgramQuizzesUsingProgramIdModel
    _$GetProgramQuizzesUsingProgramIdModelFromJson(Map<String, dynamic> json) =>
        GetProgramQuizzesUsingProgramIdModel()
          ..data = (json['data'] as List<dynamic>?)
              ?.map((e) => GetProgramQuizzesUsingProgramIdModelDatum.fromJson(
                  e as Map<String, dynamic>))
              .toList()
          ..status = (json['status'] as num?)?.toInt()
          ..message = json['message'] as String?;

Map<String, dynamic> _$GetProgramQuizzesUsingProgramIdModelToJson(
        GetProgramQuizzesUsingProgramIdModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetProgramQuizzesUsingProgramIdModelDatum
    _$GetProgramQuizzesUsingProgramIdModelDatumFromJson(
            Map<String, dynamic> json) =>
        GetProgramQuizzesUsingProgramIdModelDatum()
          ..id = (json['id'] as num?)?.toInt()
          ..level = json['level'] as String?
          ..title = json['title'] as String?
          ..numberOfQuestions = json['number_of_questions'] as String?
          ..programId = (json['program_id'] as num?)?.toInt()
          ..instructorId = (json['instructor_id'] as num?)?.toInt()
          ..questions = (json['questions'] as List<dynamic>?)
              ?.map((e) =>
                  GetProgramQuizzesUsingProgramIdQuestionModel.fromJson(
                      e as Map<String, dynamic>))
              .toList()
          ..deadline = json['deadline'] == null
              ? null
              : DateTime.parse(json['deadline'] as String);

Map<String, dynamic> _$GetProgramQuizzesUsingProgramIdModelDatumToJson(
        GetProgramQuizzesUsingProgramIdModelDatum instance) =>
    <String, dynamic>{
      'id': instance.id,
      'level': instance.level,
      'title': instance.title,
      'number_of_questions': instance.numberOfQuestions,
      'program_id': instance.programId,
      'instructor_id': instance.instructorId,
      'questions': instance.questions?.map((e) => e.toJson()).toList(),
      'deadline': instance.deadline?.toIso8601String(),
    };

GetProgramQuizzesUsingProgramIdQuestionModel
    _$GetProgramQuizzesUsingProgramIdQuestionModelFromJson(
            Map<String, dynamic> json) =>
        GetProgramQuizzesUsingProgramIdQuestionModel()
          ..id = (json['id'] as num?)?.toInt()
          ..title = json['title'] as String?
          ..type = json['type'] as String?
          ..level = json['level'] as String?
          ..mark = json['mark'] as String?
          ..status = json['status'] as String?
          ..options = (json['options'] as List<dynamic>?)
              ?.map((e) => GetProgramQuizzesUsingProgramIdOptionModel.fromJson(
                  e as Map<String, dynamic>))
              .toList();

Map<String, dynamic> _$GetProgramQuizzesUsingProgramIdQuestionModelToJson(
        GetProgramQuizzesUsingProgramIdQuestionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'level': instance.level,
      'mark': instance.mark,
      'status': instance.status,
      'options': instance.options?.map((e) => e.toJson()).toList(),
    };

GetProgramQuizzesUsingProgramIdOptionModel
    _$GetProgramQuizzesUsingProgramIdOptionModelFromJson(
            Map<String, dynamic> json) =>
        GetProgramQuizzesUsingProgramIdOptionModel()
          ..id = (json['id'] as num?)?.toInt()
          ..title = json['title'] as String?
          ..optionStatus = json['option_status'] as String?;

Map<String, dynamic> _$GetProgramQuizzesUsingProgramIdOptionModelToJson(
        GetProgramQuizzesUsingProgramIdOptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'option_status': instance.optionStatus,
    };
