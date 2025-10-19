import 'package:eazifly/data/models/home/get_my_sessions_model/get_my_sessions_model.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../details/get_user_reports_model.dart';
part 'get_user_session.g.dart';

@JsonSerializable(explicitToJson: true)
class GetUserSessionModel extends GetMySessionsEntity {
  GetUserSessionModel();

  factory GetUserSessionModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserSessionModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserSessionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetUserSessionDatumModel extends GetMySessionsSessionsDatum {
  GetUserSessionDatumModel();

  factory GetUserSessionDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserSessionDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserSessionDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetUserSessionUserModel extends GetMySessionsUsers {
  GetUserSessionUserModel();

  factory GetUserSessionUserModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserSessionUserModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserSessionUserModelToJson(this);
}
