import 'package:eazifly/domain/entities/change_session_states_to_started_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'change_session_status_to_started.g.dart';

@JsonSerializable(explicitToJson: true)
class ChangeSessionStatusToStartedModel
    extends ChangeSessionStatusToStartedEntity {
  ChangeSessionStatusToStartedModel();

  factory ChangeSessionStatusToStartedModel.fromJson(
    Map<String, dynamic> json,
  ) => _$ChangeSessionStatusToStartedModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ChangeSessionStatusToStartedModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ChangeSessionStatusToStartedDataModel
    extends ChangeSessionStatusToStartedDataEntity {
  ChangeSessionStatusToStartedDataModel();

  factory ChangeSessionStatusToStartedDataModel.fromJson(
    Map<String, dynamic> json,
  ) => _$ChangeSessionStatusToStartedDataModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ChangeSessionStatusToStartedDataModelToJson(this);
}
