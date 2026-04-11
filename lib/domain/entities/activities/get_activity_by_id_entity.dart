import 'package:eazifly/data/models/activities_model/get_activity_by_id_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetActivityByIdEntity {
  @JsonKey(name: "data")
  GetActivityByIdDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetActivityByIdEntity({
    this.data,
    this.status,
    this.message,
  });
}

class GetActivityByIdDataEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "activity_type")
  String? activityType;
  @JsonKey(name: "folder_id")
  String? folderId;
  @JsonKey(name: "flash_card")
  List<GetActivityByIdFlashCardModel>? flashCard;
  @JsonKey(name: "media")
  List<GetActivityByIdMediaModel>? media;
  @JsonKey(name: "word_wall")
  List<GetActivityByIdWordWallModel>? wordWall;

  GetActivityByIdDataEntity({
    this.id,
    this.title,
    this.activityType,
    this.folderId,
    this.flashCard,
    this.media,
    this.wordWall,
  });
}

class GetActivityByIdFlashCardEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "activity_id")
  String? activityId;
  @JsonKey(name: "activity_details")
  GetActivityByIdActivityDetailsModel? activityDetails;
  @JsonKey(name: "questions")
  List<GetActivityByIdQuestionModel>? questions;

  GetActivityByIdFlashCardEntity({
    this.id,
    this.title,
    this.activityId,
    this.activityDetails,
    this.questions,
  });
}

class GetActivityByIdActivityDetailsEntity {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "activity_type")
  String? activityType;

  GetActivityByIdActivityDetailsEntity({
    this.title,
    this.activityType,
  });
}

class GetActivityByIdQuestionEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "question")
  String? question;
  @JsonKey(name: "answer")
  String? answer;
  @JsonKey(name: "flash_card_activity_id")
  String? flashCardActivityId;

  GetActivityByIdQuestionEntity({
    this.id,
    this.question,
    this.answer,
    this.flashCardActivityId,
  });
}

class GetActivityByIdMediaEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "media_name")
  String? mediaName;
  @JsonKey(name: "media_type")
  String? mediaType;
  @JsonKey(name: "media_url")
  String? mediaUrl;

  GetActivityByIdMediaEntity({
    this.id,
    this.title,
    this.mediaName,
    this.mediaType,
    this.mediaUrl,
  });
}

class GetActivityByIdWordWallEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "iframe_url")
  String? iframeUrl;

  GetActivityByIdWordWallEntity({
    this.id,
    this.title,
    this.iframeUrl,
  });
}