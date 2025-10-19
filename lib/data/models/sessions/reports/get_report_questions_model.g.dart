// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_report_questions_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetReportQuestionsModel _$GetReportQuestionsModelFromJson(
  Map<String, dynamic> json,
) => GetReportQuestionsModel()
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?
  ..meta = json['meta'] == null
      ? null
      : GeneralMetaModel.fromJson(json['meta'] as Map<String, dynamic>)
  ..links = json['links'] == null
      ? null
      : GeneralLinksModel.fromJson(json['links'] as Map<String, dynamic>)
  ..data = (json['data'] as List<dynamic>?)
      ?.map((e) => ReportQuestionModel.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$GetReportQuestionsModelToJson(
  GetReportQuestionsModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'meta': instance.meta?.toJson(),
  'links': instance.links?.toJson(),
  'data': instance.data?.map((e) => e.toJson()).toList(),
};

ReportQuestionModel _$ReportQuestionModelFromJson(Map<String, dynamic> json) =>
    ReportQuestionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..type = json['type'] as String?
      ..options = (json['options'] as List<dynamic>?)
          ?.map((e) => ReportOptionModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$ReportQuestionModelToJson(
  ReportQuestionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'type': instance.type,
  'options': instance.options?.map((e) => e.toJson()).toList(),
};

ReportOptionModel _$ReportOptionModelFromJson(Map<String, dynamic> json) =>
    ReportOptionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?;

Map<String, dynamic> _$ReportOptionModelToJson(ReportOptionModel instance) =>
    <String, dynamic>{'id': instance.id, 'title': instance.title};
