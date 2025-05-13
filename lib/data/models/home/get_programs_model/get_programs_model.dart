import 'package:eazifly/domain/entities/get_programs_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_programs_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetProgramsModel extends GetProgramEntities {
  GetProgramsModel();

  factory GetProgramsModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramDatumModel extends GetProgramDatumEntities {
  GetProgramDatumModel();

  factory GetProgramDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ProgramSessionModel extends ProgramSessionEntities {
  ProgramSessionModel();

  factory ProgramSessionModel.fromJson(Map<String, dynamic> json) =>
      _$ProgramSessionModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProgramSessionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ProgramSessionAssignmentModel extends ProgramSessionAssignmentEntities {
  ProgramSessionAssignmentModel();

  factory ProgramSessionAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$ProgramSessionAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProgramSessionAssignmentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ProgramStudenAssignmentModel extends ProgramStudenAssignmentEntities {
  ProgramStudenAssignmentModel();

  factory ProgramStudenAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$ProgramStudenAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProgramStudenAssignmentModelToJson(this);
}
