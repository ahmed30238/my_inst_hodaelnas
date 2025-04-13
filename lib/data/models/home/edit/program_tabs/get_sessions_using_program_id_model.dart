import 'package:eazifly/domain/entities/get_sessions_using_program_id_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_sessions_using_program_id_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetSessionUsingProgramIdModel extends GetSessionsUsingProgramIdEntities {
  GetSessionUsingProgramIdModel();

  factory GetSessionUsingProgramIdModel.fromJson(Map<String, dynamic> json) =>
      _$GetSessionUsingProgramIdModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetSessionUsingProgramIdModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetSessionsUsingProgramIdDatumModel
    extends GetSessionsUsingProgramIdDatumEntities {
  GetSessionsUsingProgramIdDatumModel();

  factory GetSessionsUsingProgramIdDatumModel.fromJson(
          Map<String, dynamic> json) =>
      _$GetSessionsUsingProgramIdDatumModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetSessionsUsingProgramIdDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetSessionUsingProgramIdSessionAssignmentModel
    extends GetSessionUsingProgramIdSessionAssignmentEntities {
  GetSessionUsingProgramIdSessionAssignmentModel();

  factory GetSessionUsingProgramIdSessionAssignmentModel.fromJson(
          Map<String, dynamic> json) =>
      _$GetSessionUsingProgramIdSessionAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetSessionUsingProgramIdSessionAssignmentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetSessionUsingProgramIdStudenAssignmentModel
    extends GetSessionUsingProgramIdStudenAssignmentEntities {
  GetSessionUsingProgramIdStudenAssignmentModel();

  factory GetSessionUsingProgramIdStudenAssignmentModel.fromJson(
          Map<String, dynamic> json) =>
      _$GetSessionUsingProgramIdStudenAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetSessionUsingProgramIdStudenAssignmentModelToJson(this);
}
