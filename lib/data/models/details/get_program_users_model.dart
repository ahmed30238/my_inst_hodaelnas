import 'package:eazifly/domain/entities/get_program_users_entities.dart';
import 'package:json_annotation/json_annotation.dart';

import '../general_models/pagination_model.dart';
import '../general_models/student_model.dart';
part 'get_program_users_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetProgramUsersModel extends GetProgramUsersEntities {
  GetProgramUsersModel();

  factory GetProgramUsersModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramUsersModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramUsersModelToJson(this);
}


@JsonSerializable(explicitToJson: true)
class GetProgramUsersProgramModel extends GetProgramUsersProgramEntities {
  GetProgramUsersProgramModel();

  factory GetProgramUsersProgramModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramUsersProgramModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramUsersProgramModelToJson(this);
}
