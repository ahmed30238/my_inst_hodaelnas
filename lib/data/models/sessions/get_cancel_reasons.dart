import 'package:eazifly/domain/entities/get_cancel_session_reason_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_cancel_reasons.g.dart';

@JsonSerializable(explicitToJson: true)
class GetCancelSessionReasonModel extends GetCancelSessionReasonEntities {
  GetCancelSessionReasonModel();

  factory GetCancelSessionReasonModel.fromJson(Map<String, dynamic> json) =>
      _$GetCancelSessionReasonModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetCancelSessionReasonModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetCancelSessionReasonDatumModel
    extends GetCancelSessionReasonDatumEntities {
  GetCancelSessionReasonDatumModel();

  factory GetCancelSessionReasonDatumModel.fromJson(
          Map<String, dynamic> json) =>
      _$GetCancelSessionReasonDatumModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetCancelSessionReasonDatumModelToJson(this);
}
