import 'package:eazifly/domain/entities/get_user_session_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_user_session.g.dart';

@JsonSerializable(explicitToJson: true)
class GetUserSessionModel extends GetUserSessionEntities {
  GetUserSessionModel();

  factory GetUserSessionModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserSessionModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserSessionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetUserSessionDatumModel extends GetUserSessionDatumEntities {
  GetUserSessionDatumModel();

  factory GetUserSessionDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserSessionDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserSessionDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetUserSessionAssignmentModel extends GetUserSessionAssignmentEntities {
  GetUserSessionAssignmentModel();

  factory GetUserSessionAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserSessionAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserSessionAssignmentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetUserStudentAssignmentModel extends GetUserStudentAssignmentEntities{


  GetUserStudentAssignmentModel();

  factory GetUserStudentAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserStudentAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserStudentAssignmentModelToJson(this);
}
