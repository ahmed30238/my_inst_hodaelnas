// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_feedback_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetUserFeedbackModel _$GetUserFeedbackModelFromJson(
  Map<String, dynamic> json,
) => GetUserFeedbackModel()
  ..data = (json['data'] as List<dynamic>?)
      ?.map(
        (e) => GetUserFeedbackDatumModel.fromJson(e as Map<String, dynamic>),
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

Map<String, dynamic> _$GetUserFeedbackModelToJson(
  GetUserFeedbackModel instance,
) => <String, dynamic>{
  'data': instance.data?.map((e) => e.toJson()).toList(),
  'status': instance.status,
  'message': instance.message,
  'meta': instance.meta?.toJson(),
  'links': instance.links?.toJson(),
};

GetUserFeedbackDatumModel _$GetUserFeedbackDatumModelFromJson(
  Map<String, dynamic> json,
) => GetUserFeedbackDatumModel()
  ..id = (json['id'] as num?)?.toInt()
  ..instructor = json['instructor'] as String?
  ..user = json['user'] as String?
  ..feedback = json['feedback'] as String?
  ..date = json['date'] == null ? null : DateTime.parse(json['date'] as String)
  ..isRead = json['is_read'] as bool?;

Map<String, dynamic> _$GetUserFeedbackDatumModelToJson(
  GetUserFeedbackDatumModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'instructor': instance.instructor,
  'user': instance.user,
  'feedback': instance.feedback,
  'date': instance.date?.toIso8601String(),
  'is_read': instance.isRead,
};
