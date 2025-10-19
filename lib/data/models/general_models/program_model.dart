import 'package:eazifly/data/models/general_models/status_model.dart';
import 'package:json_annotation/json_annotation.dart';
import '../../../domain/entities/general_entities/program_entities.dart';
import '../home/get_programs_model/get_programs_model.dart';
part 'program_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GeneralProgramModel extends GeneralProgramEntities {
  GeneralProgramModel();

  factory GeneralProgramModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralProgramModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralProgramModelToJson(this);
}
