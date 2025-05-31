import 'package:eazifly/domain/entities/get_request_to_cancel_session_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_request_to_cancel_session_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetRequestToCancelSessionsModel
    extends GetRequestToCancelSessionEntities {
  GetRequestToCancelSessionsModel();

  factory GetRequestToCancelSessionsModel.fromJson(Map<String, dynamic> json) =>
      _$GetRequestToCancelSessionsModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetRequestToCancelSessionsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetRequestToCancelSessionsDatumModel
    extends GetRequestToCancelSessionsDatumEntities {
  GetRequestToCancelSessionsDatumModel();

  factory GetRequestToCancelSessionsDatumModel.fromJson(
          Map<String, dynamic> json) =>
      _$GetRequestToCancelSessionsDatumModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetRequestToCancelSessionsDatumModelToJson(this);
}
