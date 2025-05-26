import 'package:eazifly/domain/entities/get_program_users_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_program_users_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetProgramUsersModel extends GetProgramUsersEntities {
  GetProgramUsersModel();

  factory GetProgramUsersModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramUsersModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramUsersModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramUsersDatumModel extends GetProgramUsersDatumEntities {
  GetProgramUsersDatumModel();

  factory GetProgramUsersDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramUsersDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramUsersDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramUsersProgramModel extends GetProgramUsersProgramEntities {
  GetProgramUsersProgramModel();

  factory GetProgramUsersProgramModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramUsersProgramModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramUsersProgramModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramUsersStatusLabelModel
    extends GetProgramUsersStatusLabelEntities {
  GetProgramUsersStatusLabelModel();

  factory GetProgramUsersStatusLabelModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramUsersStatusLabelModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetProgramUsersStatusLabelModelToJson(this);
}
