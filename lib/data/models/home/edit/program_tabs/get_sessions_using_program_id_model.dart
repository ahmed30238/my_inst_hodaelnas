import 'package:eazifly/data/models/home/get_my_sessions_model/get_my_sessions_model.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_sessions_using_program_id_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetSessionUsingProgramIdModel extends GetMySessionsEntities {
  GetSessionUsingProgramIdModel();

  factory GetSessionUsingProgramIdModel.fromJson(Map<String, dynamic> json) =>
      _$GetSessionUsingProgramIdModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetSessionUsingProgramIdModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetSessionsUsingProgramIdDatumModel
    extends SessionsDatumEntities {
  GetSessionsUsingProgramIdDatumModel();

  factory GetSessionsUsingProgramIdDatumModel.fromJson(
          Map<String, dynamic> json) =>
      _$GetSessionsUsingProgramIdDatumModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetSessionsUsingProgramIdDatumModelToJson(this);
}


@JsonSerializable(explicitToJson: true)
class GetSessionUsingProgramIdUserModel extends GetMySessionsUsersEntities {
    GetSessionUsingProgramIdUserModel();

    factory GetSessionUsingProgramIdUserModel.fromJson(Map<String, dynamic> json) => _$GetSessionUsingProgramIdUserModelFromJson(json);

    Map<String, dynamic> toJson() => _$GetSessionUsingProgramIdUserModelToJson(this);
}

