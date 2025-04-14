import 'package:eazifly/domain/entities/delete_feedback_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'delete_feedback.g.dart';

@JsonSerializable(explicitToJson: true)
class DeleteFeedBackModel extends DeleteFeedbackEntities {
  const DeleteFeedBackModel();

  factory DeleteFeedBackModel.fromJson(Map<String, dynamic> json) =>
      _$DeleteFeedBackModelFromJson(json);

  Map<String, dynamic> toJson() => _$DeleteFeedBackModelToJson(this);
}
