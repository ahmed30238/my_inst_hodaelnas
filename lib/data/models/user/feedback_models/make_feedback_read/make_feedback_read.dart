import 'package:eazifly/domain/entities/make_feedback_read_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'make_feedback_read.g.dart';

@JsonSerializable(explicitToJson: true)
class MakeFeedbackReadModel extends MakeFeedbackReadEntities {
  MakeFeedbackReadModel();

  factory MakeFeedbackReadModel.fromJson(Map<String, dynamic> json) =>
      _$MakeFeedbackReadModelFromJson(json);

  Map<String, dynamic> toJson() => _$MakeFeedbackReadModelToJson(this);
}
