// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'feedbacks_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GeneralFeedbacksListModel _$GeneralFeedbacksListModelFromJson(
  Map<String, dynamic> json,
) => GeneralFeedbacksListModel()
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
        (e) => GeneralFeedbackDatumModel.fromJson(e as Map<String, dynamic>),
      )
      .toList();

Map<String, dynamic> _$GeneralFeedbacksListModelToJson(
  GeneralFeedbacksListModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'meta': instance.meta?.toJson(),
  'links': instance.links?.toJson(),
  'data': instance.data?.map((e) => e.toJson()).toList(),
};

GeneralFeedbackDatumModel _$GeneralFeedbackDatumModelFromJson(
  Map<String, dynamic> json,
) => GeneralFeedbackDatumModel()
  ..id = (json['id'] as num?)?.toInt()
  ..instructor = json['instructor'] as String?
  ..user = json['user'] as String?
  ..feedback = json['feedback'] as String?
  ..date = json['date'] == null ? null : DateTime.parse(json['date'] as String)
  ..isRead = json['is_read'] as bool?;

Map<String, dynamic> _$GeneralFeedbackDatumModelToJson(
  GeneralFeedbackDatumModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'instructor': instance.instructor,
  'user': instance.user,
  'feedback': instance.feedback,
  'date': instance.date?.toIso8601String(),
  'is_read': instance.isRead,
};
