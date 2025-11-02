import 'package:json_annotation/json_annotation.dart';
import 'package:eazifly/domain/entities/get_cancelation_requests_entities.dart';
part 'get_cancelation_requests_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetCancelationRequestsModel extends GetCancelationRequestsEntity {
  GetCancelationRequestsModel();

  factory GetCancelationRequestsModel.fromJson(Map<String, dynamic> json) =>
      _$GetCancelationRequestsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetCancelationRequestsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class CancelationRequestDatumModel extends CancelationRequestDatumEntity {
  CancelationRequestDatumModel();

  factory CancelationRequestDatumModel.fromJson(Map<String, dynamic> json) =>
      _$CancelationRequestDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$CancelationRequestDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetCancelationRequestsSessionModel
    extends GetCancelationRequestsSessionEntity {
  GetCancelationRequestsSessionModel();

  factory GetCancelationRequestsSessionModel.fromJson(
    Map<String, dynamic> json,
  ) => _$GetCancelationRequestsSessionModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetCancelationRequestsSessionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetCancelationRequestsStatusModel
    extends GetCancelationRequestsStatusEntity {
  GetCancelationRequestsStatusModel();

  factory GetCancelationRequestsStatusModel.fromJson(
    Map<String, dynamic> json,
  ) => _$GetCancelationRequestsStatusModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetCancelationRequestsStatusModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetCancelationRequestsUserModel extends GetCancelationRequestsUserEntity {
  GetCancelationRequestsUserModel();

  factory GetCancelationRequestsUserModel.fromJson(Map<String, dynamic> json) =>
      _$GetCancelationRequestsUserModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetCancelationRequestsUserModelToJson(this);
}
