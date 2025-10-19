// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quiz_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GeneralQuizzesListModel _$GeneralQuizzesListModelFromJson(
  Map<String, dynamic> json,
) => GeneralQuizzesListModel()
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?
  ..meta = json['meta'] == null
      ? null
      : GeneralMetaModel.fromJson(json['meta'] as Map<String, dynamic>)
  ..links = json['links'] == null
      ? null
      : GeneralLinksModel.fromJson(json['links'] as Map<String, dynamic>)
  ..data = (json['data'] as List<dynamic>?)
      ?.map(
        (e) => GeneralQuizzesListDatumModel.fromJson(e as Map<String, dynamic>),
      )
      .toList();

Map<String, dynamic> _$GeneralQuizzesListModelToJson(
  GeneralQuizzesListModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'meta': instance.meta?.toJson(),
  'links': instance.links?.toJson(),
  'data': instance.data?.map((e) => e.toJson()).toList(),
};

GeneralQuizzesListDatumModel _$GeneralQuizzesListDatumModelFromJson(
  Map<String, dynamic> json,
) => GeneralQuizzesListDatumModel()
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
        (e) =>
            GeneralQuizzesListQuestionModel.fromJson(e as Map<String, dynamic>),
      )
      .toList()
  ..userAnswer = json['user_answer'] == null
      ? null
      : GeneralQuizzesListUserAnswerModel.fromJson(
          json['user_answer'] as Map<String, dynamic>,
        )
  ..deadline = json['deadline'] == null
      ? null
      : DateTime.parse(json['deadline'] as String);

Map<String, dynamic> _$GeneralQuizzesListDatumModelToJson(
  GeneralQuizzesListDatumModel instance,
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

GeneralQuizzesListQuestionModel _$GeneralQuizzesListQuestionModelFromJson(
  Map<String, dynamic> json,
) => GeneralQuizzesListQuestionModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..type = json['type'] as String?
  ..level = json['level'] as String?
  ..mark = json['mark'] as String?
  ..status = json['status'] as String?
  ..options = (json['options'] as List<dynamic>?)
      ?.map(
        (e) =>
            GeneralQuizzesListOptionModel.fromJson(e as Map<String, dynamic>),
      )
      .toList();

Map<String, dynamic> _$GeneralQuizzesListQuestionModelToJson(
  GeneralQuizzesListQuestionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'type': instance.type,
  'level': instance.level,
  'mark': instance.mark,
  'status': instance.status,
  'options': instance.options?.map((e) => e.toJson()).toList(),
};

GeneralQuizzesListOptionModel _$GeneralQuizzesListOptionModelFromJson(
  Map<String, dynamic> json,
) => GeneralQuizzesListOptionModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..optionStatus = json['option_status'] as String?;

Map<String, dynamic> _$GeneralQuizzesListOptionModelToJson(
  GeneralQuizzesListOptionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'option_status': instance.optionStatus,
};

GeneralQuizzesListUserAnswerModel _$GeneralQuizzesListUserAnswerModelFromJson(
  Map<String, dynamic> json,
) => GeneralQuizzesListUserAnswerModel()
  ..status = json['status'] as String?
  ..totalMark = json['total_mark'] as String?
  ..fullMark = json['full_mark'] as String?
  ..questionAnswer = json['question_answer'] as List<dynamic>?;

Map<String, dynamic> _$GeneralQuizzesListUserAnswerModelToJson(
  GeneralQuizzesListUserAnswerModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'total_mark': instance.totalMark,
  'full_mark': instance.fullMark,
  'question_answer': instance.questionAnswer,
};
