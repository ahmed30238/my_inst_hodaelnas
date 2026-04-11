// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_activity_by_id_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetActivityByIdModel _$GetActivityByIdModelFromJson(
  Map<String, dynamic> json,
) => GetActivityByIdModel()
  ..data = json['data'] == null
      ? null
      : GetActivityByIdDataModel.fromJson(json['data'] as Map<String, dynamic>)
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?;

Map<String, dynamic> _$GetActivityByIdModelToJson(
  GetActivityByIdModel instance,
) => <String, dynamic>{
  'data': instance.data?.toJson(),
  'status': instance.status,
  'message': instance.message,
};

GetActivityByIdDataModel _$GetActivityByIdDataModelFromJson(
  Map<String, dynamic> json,
) => GetActivityByIdDataModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..activityType = json['activity_type'] as String?
  ..folderId = json['folder_id'] as String?
  ..flashCard = (json['flash_card'] as List<dynamic>?)
      ?.map(
        (e) =>
            GetActivityByIdFlashCardModel.fromJson(e as Map<String, dynamic>),
      )
      .toList()
  ..media = (json['media'] as List<dynamic>?)
      ?.map(
        (e) => GetActivityByIdMediaModel.fromJson(e as Map<String, dynamic>),
      )
      .toList()
  ..wordWall = (json['word_wall'] as List<dynamic>?)
      ?.map(
        (e) => GetActivityByIdWordWallModel.fromJson(e as Map<String, dynamic>),
      )
      .toList();

Map<String, dynamic> _$GetActivityByIdDataModelToJson(
  GetActivityByIdDataModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'activity_type': instance.activityType,
  'folder_id': instance.folderId,
  'flash_card': instance.flashCard?.map((e) => e.toJson()).toList(),
  'media': instance.media?.map((e) => e.toJson()).toList(),
  'word_wall': instance.wordWall?.map((e) => e.toJson()).toList(),
};

GetActivityByIdFlashCardModel _$GetActivityByIdFlashCardModelFromJson(
  Map<String, dynamic> json,
) => GetActivityByIdFlashCardModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..activityId = json['activity_id'] as String?
  ..activityDetails = json['activity_details'] == null
      ? null
      : GetActivityByIdActivityDetailsModel.fromJson(
          json['activity_details'] as Map<String, dynamic>,
        )
  ..questions = (json['questions'] as List<dynamic>?)
      ?.map(
        (e) => GetActivityByIdQuestionModel.fromJson(e as Map<String, dynamic>),
      )
      .toList();

Map<String, dynamic> _$GetActivityByIdFlashCardModelToJson(
  GetActivityByIdFlashCardModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'activity_id': instance.activityId,
  'activity_details': instance.activityDetails?.toJson(),
  'questions': instance.questions?.map((e) => e.toJson()).toList(),
};

GetActivityByIdActivityDetailsModel
_$GetActivityByIdActivityDetailsModelFromJson(Map<String, dynamic> json) =>
    GetActivityByIdActivityDetailsModel()
      ..title = json['title'] as String?
      ..activityType = json['activity_type'] as String?;

Map<String, dynamic> _$GetActivityByIdActivityDetailsModelToJson(
  GetActivityByIdActivityDetailsModel instance,
) => <String, dynamic>{
  'title': instance.title,
  'activity_type': instance.activityType,
};

GetActivityByIdQuestionModel _$GetActivityByIdQuestionModelFromJson(
  Map<String, dynamic> json,
) => GetActivityByIdQuestionModel()
  ..id = (json['id'] as num?)?.toInt()
  ..question = json['question'] as String?
  ..answer = json['answer'] as String?
  ..flashCardActivityId = json['flash_card_activity_id'] as String?;

Map<String, dynamic> _$GetActivityByIdQuestionModelToJson(
  GetActivityByIdQuestionModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'question': instance.question,
  'answer': instance.answer,
  'flash_card_activity_id': instance.flashCardActivityId,
};

GetActivityByIdMediaModel _$GetActivityByIdMediaModelFromJson(
  Map<String, dynamic> json,
) => GetActivityByIdMediaModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..mediaName = json['media_name'] as String?
  ..mediaType = json['media_type'] as String?
  ..mediaUrl = json['media_url'] as String?;

Map<String, dynamic> _$GetActivityByIdMediaModelToJson(
  GetActivityByIdMediaModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'media_name': instance.mediaName,
  'media_type': instance.mediaType,
  'media_url': instance.mediaUrl,
};

GetActivityByIdWordWallModel _$GetActivityByIdWordWallModelFromJson(
  Map<String, dynamic> json,
) => GetActivityByIdWordWallModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..iframeUrl = json['iframe_url'] as String?;

Map<String, dynamic> _$GetActivityByIdWordWallModelToJson(
  GetActivityByIdWordWallModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'iframe_url': instance.iframeUrl,
};
