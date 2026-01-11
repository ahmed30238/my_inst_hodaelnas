import 'package:eazifly/domain/entities/activities/flashcards/get_flashcard_by_id.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_flash_card_by_id_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetFlashCardByIdModel extends GetFlashCardByIdEntity {
  GetFlashCardByIdModel();

  factory GetFlashCardByIdModel.fromJson(Map<String, dynamic> json) =>
      _$GetFlashCardByIdModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetFlashCardByIdModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetFlashCardByIdDataModel extends GetFlashCardByIdDataEntity {
  GetFlashCardByIdDataModel();

  factory GetFlashCardByIdDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetFlashCardByIdDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetFlashCardByIdDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetFlashCardByIdActivityDetailsModel extends GetFlashCardByIdActivityDetailsEntity {
  GetFlashCardByIdActivityDetailsModel();

  factory GetFlashCardByIdActivityDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$GetFlashCardByIdActivityDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetFlashCardByIdActivityDetailsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetFlashCardByIdQuestionElementModel extends GetFlashCardByIdQuestionElementEntity {
  GetFlashCardByIdQuestionElementModel();

  factory GetFlashCardByIdQuestionElementModel.fromJson(Map<String, dynamic> json) =>
      _$GetFlashCardByIdQuestionElementModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetFlashCardByIdQuestionElementModelToJson(this);
}