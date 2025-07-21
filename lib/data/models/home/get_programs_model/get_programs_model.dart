import 'package:eazifly/data/models/home/get_my_sessions_model/get_my_sessions_model.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:eazifly/domain/entities/get_programs_entities.dart';

part 'get_programs_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetProgramsModel extends GetProgramsEntity {
  GetProgramsModel();

  factory GetProgramsModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetProgramsDatumModel extends GetProgramsDatumEntity {
  GetProgramsDatumModel();

  factory GetProgramsDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramsDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramsDatumModelToJson(this);
}

@JsonSerializable(explicitToJson :true)
class GetProgramsHostModel extends GetProgramsHostEntity {
  GetProgramsHostModel();

  factory GetProgramsHostModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramsHostModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramsHostModelToJson(this);
}

@JsonSerializable(explicitToJson :true)
class GetProgramsInstructurModel extends GetProgramsInstructurEntity {
  GetProgramsInstructurModel();

  factory GetProgramsInstructurModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramsInstructurModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramsInstructurModelToJson(this);
}

@JsonSerializable(explicitToJson :true)
class GetProgramsStatusModel extends GeneralStatusEntity {
  GetProgramsStatusModel();

  factory GetProgramsStatusModel.fromJson(Map<String, dynamic> json) =>
      _$GetProgramsStatusModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetProgramsStatusModelToJson(this);
}
