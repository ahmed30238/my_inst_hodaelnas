// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_qusetion.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostQuestionModel _$PostQuestionModelFromJson(Map<String, dynamic> json) =>
    PostQuestionModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$PostQuestionModelToJson(PostQuestionModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'status': instance.status,
      'message': instance.message,
    };
