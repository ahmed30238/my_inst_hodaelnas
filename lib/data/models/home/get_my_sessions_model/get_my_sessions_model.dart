import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../details/get_user_reports_model.dart';

part 'get_my_sessions_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetMySessionsModel extends GetMySessionsEntity {
  GetMySessionsModel();

  factory GetMySessionsModel.fromJson(Map<String, dynamic> json) =>
      _$GetMySessionsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMySessionsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetMySessionsSessionsDatumModel extends GetMySessionsSessionsDatum {
  GetMySessionsSessionsDatumModel();

  factory GetMySessionsSessionsDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetMySessionsSessionsDatumModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetMySessionsSessionsDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetMySessionsStatusModel extends GeneralStatusEntity {
  GetMySessionsStatusModel();

  factory GetMySessionsStatusModel.fromJson(Map<String, dynamic> json) =>
      _$GetMySessionsStatusModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMySessionsStatusModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetMySessionsUsersModel extends GetMySessionsUsers {
  GetMySessionsUsersModel();

  factory GetMySessionsUsersModel.fromJson(Map<String, dynamic> json) =>
      _$GetMySessionsUsersModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMySessionsUsersModelToJson(this);
}