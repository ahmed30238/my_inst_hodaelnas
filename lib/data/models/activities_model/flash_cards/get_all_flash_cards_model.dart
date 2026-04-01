import 'package:eazifly/data/models/general_models/pagination_model.dart';
import 'package:eazifly/domain/entities/activities/flashcards/get_all_flashcards_entity.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_all_flash_cards_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllFlashCardsModel extends GetAllFlashCardsEntity {
  GetAllFlashCardsModel();

  factory GetAllFlashCardsModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllFlashCardsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllFlashCardsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAllFlashCardsDatumModel extends GetAllFlashCardsDatumEntity {
  GetAllFlashCardsDatumModel();

  factory GetAllFlashCardsDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllFlashCardsDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllFlashCardsDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAllFlashCardsActivityDetailsModel extends GetAllFlashCardsActivityDetailsEntity {
  GetAllFlashCardsActivityDetailsModel();

  factory GetAllFlashCardsActivityDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllFlashCardsActivityDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllFlashCardsActivityDetailsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAllFlashCardsQuestionElementModel extends GetAllFlashCardsQuestionElementEntity {
  GetAllFlashCardsQuestionElementModel();

  factory GetAllFlashCardsQuestionElementModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllFlashCardsQuestionElementModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllFlashCardsQuestionElementModelToJson(this);
}