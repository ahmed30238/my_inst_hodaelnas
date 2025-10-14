import 'package:eazifly/domain/entities/get_my_students.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../details/get_user_reports_model.dart';

part 'get_my_students_model.g.dart';

// ================ MODELS ================

@JsonSerializable(explicitToJson: true)
class GetMyStudentsModel extends GetMyStudentsEntity {
  GetMyStudentsModel();

  factory GetMyStudentsModel.fromJson(Map<String, dynamic> json) => _$GetMyStudentsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMyStudentsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class DatumModel extends DatumEntity {
  DatumModel();

  factory DatumModel.fromJson(Map<String, dynamic> json) => _$DatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$DatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class DatumProgramModel extends DatumProgramEntity {
  DatumProgramModel();

  factory DatumProgramModel.fromJson(Map<String, dynamic> json) => _$DatumProgramModelFromJson(json);

  Map<String, dynamic> toJson() => _$DatumProgramModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class InstructurModel extends InstructurEntity {
  InstructurModel();

  factory InstructurModel.fromJson(Map<String, dynamic> json) => _$InstructurModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstructurModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StudentModel extends StudentEntity {
  StudentModel();

  factory StudentModel.fromJson(Map<String, dynamic> json) => _$StudentModelFromJson(json);

  Map<String, dynamic> toJson() => _$StudentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ProgramElementModel extends ProgramElementEntity {
  ProgramElementModel();

  factory ProgramElementModel.fromJson(Map<String, dynamic> json) => _$ProgramElementModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProgramElementModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StatusLabelModel extends StatusLabelEntity {
  StatusLabelModel();

  factory StatusLabelModel.fromJson(Map<String, dynamic> json) => _$StatusLabelModelFromJson(json);

  Map<String, dynamic> toJson() => _$StatusLabelModelToJson(this);
}