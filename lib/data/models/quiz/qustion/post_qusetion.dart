import 'package:eazifly/domain/entities/post_question_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'post_qusetion.g.dart';

@JsonSerializable(explicitToJson: true)
class PostQuestionModel extends PostQuestionEntities{
  PostQuestionModel();

  factory PostQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$PostQuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostQuestionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PostQuestionDataModel extends PostQuestionDataEntities{
  PostQuestionDataModel();

  factory PostQuestionDataModel.fromJson(Map<String, dynamic> json) =>
      _$PostQuestionDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostQuestionDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PostQuestionOptionModel extends PostQuestionOPtionEntities{
  PostQuestionOptionModel();

  factory PostQuestionOptionModel.fromJson(Map<String, dynamic> json) =>
      _$PostQuestionOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostQuestionOptionModelToJson(this);
}

