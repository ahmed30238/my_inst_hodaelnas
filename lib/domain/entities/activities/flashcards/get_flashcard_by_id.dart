import 'package:eazifly/data/models/activities_model/flash_cards/get_flash_card_by_id_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetFlashCardByIdEntity {
  @JsonKey(name: "data")
  GetFlashCardByIdDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetFlashCardByIdEntity({
    this.data,
    this.status,
    this.message,
  });
}

class GetFlashCardByIdDataEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "activity_id")
  String? activityId;
  @JsonKey(name: "activity_details")
  GetFlashCardByIdActivityDetailsModel? activityDetails;
  @JsonKey(name: "questions")
  List<GetFlashCardByIdQuestionElementModel>? questions;

  GetFlashCardByIdDataEntity({
    this.id,
    this.title,
    this.activityId,
    this.activityDetails,
    this.questions,
  });
}

class GetFlashCardByIdActivityDetailsEntity {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "activity_type")
  String? activityType;

  GetFlashCardByIdActivityDetailsEntity({
    this.title,
    this.activityType,
  });
}

class GetFlashCardByIdQuestionElementEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "question")
  String? question;
  @JsonKey(name: "answer")
  String? answer;
  @JsonKey(name: "flash_card_activity_id")
  String? flashCardActivityId;

  GetFlashCardByIdQuestionElementEntity({
    this.id,
    this.question,
    this.answer,
    this.flashCardActivityId,
  });
}