import 'package:eazifly/data/models/activities_model/flash_cards/get_all_flash_cards_model.dart';
import 'package:eazifly/domain/entities/base_entity/paginated_response_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class GetAllFlashCardsEntity extends PaginatedResponseEntity {
  @JsonKey(name: "data")
  List<GetAllFlashCardsDatumModel>? data;


  GetAllFlashCardsEntity({
    this.data,
    super.status,
    super.message,
    super.meta,
    super.links,
  });
}

class GetAllFlashCardsDatumEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "activity_id")
  String? activityId;
  @JsonKey(name: "activity_details")
  GetAllFlashCardsActivityDetailsModel? activityDetails;
  @JsonKey(name: "questions")
  List<GetAllFlashCardsQuestionElementModel>? questions;

  GetAllFlashCardsDatumEntity({
    this.id,
    this.title,
    this.activityId,
    this.activityDetails,
    this.questions,
  });
}

class GetAllFlashCardsActivityDetailsEntity {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "activity_type")
  String? activityType;

  GetAllFlashCardsActivityDetailsEntity({
    this.title,
    this.activityType,
  });
}

class GetAllFlashCardsQuestionElementEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "question")
  String? question;
  @JsonKey(name: "answer")
  String? answer;
  @JsonKey(name: "flash_card_activity_id")
  String? flashCardActivityId;

  GetAllFlashCardsQuestionElementEntity({
    this.id,
    this.question,
    this.answer,
    this.flashCardActivityId,
  });
}