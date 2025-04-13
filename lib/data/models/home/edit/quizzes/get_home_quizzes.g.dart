// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_home_quizzes.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetHomeQuizzesModel _$GetHomeQuizzesModelFromJson(Map<String, dynamic> json) =>
    GetHomeQuizzesModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) =>
              GetHomeQuizzesDatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetHomeQuizzesModelToJson(
        GetHomeQuizzesModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetHomeQuizzesDatumModel _$GetHomeQuizzesDatumModelFromJson(
        Map<String, dynamic> json) =>
    GetHomeQuizzesDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..programTitle = json['program_title'] as String?
      ..status = json['status'] as String?
      ..programId = (json['program_id'] as num?)?.toInt()
      ..students = json['students'] as List<dynamic>?;

Map<String, dynamic> _$GetHomeQuizzesDatumModelToJson(
        GetHomeQuizzesDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'program_title': instance.programTitle,
      'status': instance.status,
      'program_id': instance.programId,
      'students': instance.students,
    };
