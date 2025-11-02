import 'package:json_annotation/json_annotation.dart';
import 'package:eazifly/domain/entities/get_programs_entities.dart';

import '../../general_models/program_model.dart';

part 'get_programs_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetProgramsModel extends GetProgramsEntity {
  GetProgramsModel();

  factory GetProgramsModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramsHostModel extends GetProgramsHostEntity {
  GetProgramsHostModel();

  factory GetProgramsHostModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramsHostModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramsHostModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramsInstructurModel extends GetProgramsInstructurEntity {
  GetProgramsInstructurModel();

  factory GetProgramsInstructurModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramsInstructurModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramsInstructurModelToJson(this);
}
