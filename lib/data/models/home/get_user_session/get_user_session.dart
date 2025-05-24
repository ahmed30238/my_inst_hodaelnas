import 'package:eazifly/data/models/home/get_my_sessions_model/get_my_sessions_model.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_user_session.g.dart';

@JsonSerializable(explicitToJson: true)
class GetUserSessionModel extends GetMySessionsEntities {
  GetUserSessionModel();

  factory GetUserSessionModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserSessionModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserSessionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetUserSessionDatumModel extends SessionsDatumEntities {
  GetUserSessionDatumModel();

  factory GetUserSessionDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserSessionDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserSessionDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetUserSessionUserModel extends GetMySessionsUsersEntities {
  GetUserSessionUserModel();

  factory GetUserSessionUserModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserSessionUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserSessionUserModelToJson(this);
}
