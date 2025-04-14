// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_feedback_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostFeedbackModel _$PostFeedbackModelFromJson(Map<String, dynamic> json) =>
    PostFeedbackModel()
      ..data = json['data'] == null
          ? null
          : PostFeedbackData.fromJson(json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$PostFeedbackModelToJson(PostFeedbackModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

PostFeedbackData _$PostFeedbackDataFromJson(Map<String, dynamic> json) =>
    PostFeedbackData()
      ..id = (json['id'] as num?)?.toInt()
      ..instructor = json['instructor'] as String?
      ..user = json['user'] as String?
      ..feedback = json['feedback'] as String?;

Map<String, dynamic> _$PostFeedbackDataToJson(PostFeedbackData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'instructor': instance.instructor,
      'user': instance.user,
      'feedback': instance.feedback,
    };
