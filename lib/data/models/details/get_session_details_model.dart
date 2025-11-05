import 'package:eazifly/domain/entities/get_session_details_entities.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/general_entities/taps_entities/session_item_entity.dart';
import '../general_models/status_model.dart';

part 'get_session_details_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetSessionDetailsModel extends GetSessionDetailsEntities {
  GetSessionDetailsModel();

  factory GetSessionDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$GetSessionDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetSessionDetailsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetSessionDetailsDataModel extends SessionsDetailsDatumEntities {
  GetSessionDetailsDataModel();

  factory GetSessionDetailsDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetSessionDetailsDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetSessionDetailsDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetSessionDetailsUserModel extends GetSessionDetailsUsersEntities {
  GetSessionDetailsUserModel();

  factory GetSessionDetailsUserModel.fromJson(Map<String, dynamic> json) =>
      _$GetSessionDetailsUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetSessionDetailsUserModelToJson(this);
}
