import 'package:eazifly/domain/entities/get_user_feedback_entities.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../details/get_user_reports_model.dart';

part 'user_feedback_model.g.dart';
@JsonSerializable(explicitToJson: true)
class GetUserFeedbackModel extends GetUserFeedbackEntities{


    GetUserFeedbackModel();

    factory GetUserFeedbackModel.fromJson(Map<String, dynamic> json) => _$GetUserFeedbackModelFromJson(json);

    Map<String, dynamic> toJson() => _$GetUserFeedbackModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetUserFeedbackDatumModel extends GetUserFeedbackDatumEntities{


    GetUserFeedbackDatumModel();

    factory GetUserFeedbackDatumModel.fromJson(Map<String, dynamic> json) => _$GetUserFeedbackDatumModelFromJson(json);

    Map<String, dynamic> toJson() => _$GetUserFeedbackDatumModelToJson(this);
}
