import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_my_sessions_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetMySessionsModel extends GetMySessionsEntities {
  GetMySessionsModel();

  factory GetMySessionsModel.fromJson(Map<String, dynamic> json) =>
      _$GetMySessionsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMySessionsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SessionsDatumModel extends SessionsDatumEntities {
  SessionsDatumModel();

  factory SessionsDatumModel.fromJson(Map<String, dynamic> json) =>
      _$SessionsDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$SessionsDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetMySessionSessionAssignmentModel
    extends GetMySessionSessionAssignmentEntities {
  GetMySessionSessionAssignmentModel();

  factory GetMySessionSessionAssignmentModel.fromJson(
          Map<String, dynamic> json) =>
      _$GetMySessionSessionAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetMySessionSessionAssignmentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetMySessionsStudenAssignmentModel
    extends GetMySessionsStudenAssignmentEntities {
  GetMySessionsStudenAssignmentModel();

  factory GetMySessionsStudenAssignmentModel.fromJson(
          Map<String, dynamic> json) =>
      _$GetMySessionsStudenAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetMySessionsStudenAssignmentModelToJson(this);
}
