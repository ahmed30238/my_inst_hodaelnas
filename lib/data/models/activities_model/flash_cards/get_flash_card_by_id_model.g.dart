// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_flash_card_by_id_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetFlashCardByIdModel _$GetFlashCardByIdModelFromJson(
  Map<String, dynamic> json,
) => GetFlashCardByIdModel()
  ..data = json['data'] == null
      ? null
      : GetFlashCardByIdDataModel.fromJson(json['data'] as Map<String, dynamic>)
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?;

Map<String, dynamic> _$GetFlashCardByIdModelToJson(
  GetFlashCardByIdModel instance,
) => <String, dynamic>{
  'data': instance.data?.toJson(),
  'status': instance.status,
  'message': instance.message,
};

GetFlashCardByIdDataModel _$GetFlashCardByIdDataModelFromJson(
  Map<String, dynamic> json,
) => GetFlashCardByIdDataModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..activityId = json['activity_id'] as String?
  ..activityDetails = json['activity_details'] == null
      ? null
      : GetFlashCardByIdActivityDetailsModel.fromJson(
          json['activity_details'] as Map<String, dynamic>,
        )
  ..questions = (json['questions'] as List<dynamic>?)
      ?.map(
        (e) => GetFlashCardByIdQuestionElementModel.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList();

Map<String, dynamic> _$GetFlashCardByIdDataModelToJson(
  GetFlashCardByIdDataModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'activity_id': instance.activityId,
  'activity_details': instance.activityDetails?.toJson(),
  'questions': instance.questions?.map((e) => e.toJson()).toList(),
};

GetFlashCardByIdActivityDetailsModel
_$GetFlashCardByIdActivityDetailsModelFromJson(Map<String, dynamic> json) =>
    GetFlashCardByIdActivityDetailsModel()
      ..title = json['title'] as String?
      ..activityType = json['activity_type'] as String?;

Map<String, dynamic> _$GetFlashCardByIdActivityDetailsModelToJson(
  GetFlashCardByIdActivityDetailsModel instance,
) => <String, dynamic>{
  'title': instance.title,
  'activity_type': instance.activityType,
};

GetFlashCardByIdQuestionElementModel
_$GetFlashCardByIdQuestionElementModelFromJson(Map<String, dynamic> json) =>
    GetFlashCardByIdQuestionElementModel()
      ..id = (json['id'] as num?)?.toInt()
      ..question = json['question'] as String?
      ..answer = json['answer'] as String?
      ..flashCardActivityId = json['flash_card_activity_id'] as String?;

Map<String, dynamic> _$GetFlashCardByIdQuestionElementModelToJson(
  GetFlashCardByIdQuestionElementModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'question': instance.question,
  'answer': instance.answer,
  'flash_card_activity_id': instance.flashCardActivityId,
};
