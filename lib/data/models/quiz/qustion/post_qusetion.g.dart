// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_qusetion.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostQuestionModel _$PostQuestionModelFromJson(Map<String, dynamic> json) =>
    PostQuestionModel()
      ..data = json['data'] == null
          ? null
          : PostQuestionDataModel.fromJson(json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$PostQuestionModelToJson(PostQuestionModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

PostQuestionDataModel _$PostQuestionDataModelFromJson(
        Map<String, dynamic> json) =>
    PostQuestionDataModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..type = json['type'] as String?
      ..level = json['level'] as String?
      ..mark = (json['mark'] as num?)?.toInt()
      ..status = json['status'] as String?
      ..options = (json['options'] as List<dynamic>?)
          ?.map((e) =>
              PostQuestionOptionModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$PostQuestionDataModelToJson(
        PostQuestionDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'type': instance.type,
      'level': instance.level,
      'mark': instance.mark,
      'status': instance.status,
      'options': instance.options?.map((e) => e.toJson()).toList(),
    };

PostQuestionOptionModel _$PostQuestionOptionModelFromJson(
        Map<String, dynamic> json) =>
    PostQuestionOptionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..optionStatus = json['option_status'] as String?;

Map<String, dynamic> _$PostQuestionOptionModelToJson(
        PostQuestionOptionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'option_status': instance.optionStatus,
    };
