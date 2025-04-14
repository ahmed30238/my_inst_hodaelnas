import 'package:eazifly/domain/entities/post_feedback_entities.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_feedback_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PostFeedbackModel extends PostFeedbackEntities {
  PostFeedbackModel();

  factory PostFeedbackModel.fromJson(Map<String, dynamic> json) =>
      _$PostFeedbackModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostFeedbackModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PostFeedbackData extends PostFeedbackDataEntities {
  PostFeedbackData();

  factory PostFeedbackData.fromJson(Map<String, dynamic> json) =>
      _$PostFeedbackDataFromJson(json);

  Map<String, dynamic> toJson() => _$PostFeedbackDataToJson(this);
}
