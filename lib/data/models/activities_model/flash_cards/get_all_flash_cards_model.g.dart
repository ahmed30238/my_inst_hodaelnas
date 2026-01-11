// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_all_flash_cards_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAllFlashCardsModel _$GetAllFlashCardsModelFromJson(
  Map<String, dynamic> json,
) => GetAllFlashCardsModel()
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
        (e) => GetAllFlashCardsDatumModel.fromJson(e as Map<String, dynamic>),
      )
      .toList();

Map<String, dynamic> _$GetAllFlashCardsModelToJson(
  GetAllFlashCardsModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'meta': instance.meta?.toJson(),
  'links': instance.links?.toJson(),
  'data': instance.data?.map((e) => e.toJson()).toList(),
};

GetAllFlashCardsDatumModel _$GetAllFlashCardsDatumModelFromJson(
  Map<String, dynamic> json,
) => GetAllFlashCardsDatumModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..activityId = json['activity_id'] as String?
  ..activityDetails = json['activity_details'] == null
      ? null
      : GetAllFlashCardsActivityDetailsModel.fromJson(
          json['activity_details'] as Map<String, dynamic>,
        )
  ..questions = (json['questions'] as List<dynamic>?)
      ?.map(
        (e) => GetAllFlashCardsQuestionElementModel.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList();

Map<String, dynamic> _$GetAllFlashCardsDatumModelToJson(
  GetAllFlashCardsDatumModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'activity_id': instance.activityId,
  'activity_details': instance.activityDetails?.toJson(),
  'questions': instance.questions?.map((e) => e.toJson()).toList(),
};

GetAllFlashCardsActivityDetailsModel
_$GetAllFlashCardsActivityDetailsModelFromJson(Map<String, dynamic> json) =>
    GetAllFlashCardsActivityDetailsModel()
      ..title = json['title'] as String?
      ..activityType = json['activity_type'] as String?;

Map<String, dynamic> _$GetAllFlashCardsActivityDetailsModelToJson(
  GetAllFlashCardsActivityDetailsModel instance,
) => <String, dynamic>{
  'title': instance.title,
  'activity_type': instance.activityType,
};

GetAllFlashCardsQuestionElementModel
_$GetAllFlashCardsQuestionElementModelFromJson(Map<String, dynamic> json) =>
    GetAllFlashCardsQuestionElementModel()
      ..id = (json['id'] as num?)?.toInt()
      ..question = json['question'] as String?
      ..answer = json['answer'] as String?
      ..flashCardActivityId = json['flash_card_activity_id'] as String?;

Map<String, dynamic> _$GetAllFlashCardsQuestionElementModelToJson(
  GetAllFlashCardsQuestionElementModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'question': instance.question,
  'answer': instance.answer,
  'flash_card_activity_id': instance.flashCardActivityId,
};
