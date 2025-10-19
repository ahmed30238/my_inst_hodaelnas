import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';
import 'package:json_annotation/json_annotation.dart';

import '../pagination_model.dart';

part 'feedbacks_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GeneralFeedbacksListModel extends GeneralFeedbacksListEntities {
  GeneralFeedbacksListModel();

  factory GeneralFeedbacksListModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralFeedbacksListModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralFeedbacksListModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GeneralFeedbackDatumModel extends GeneralFeedbackDatumEntity {
  GeneralFeedbackDatumModel();

  factory GeneralFeedbackDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralFeedbackDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralFeedbackDatumModelToJson(this);
}
