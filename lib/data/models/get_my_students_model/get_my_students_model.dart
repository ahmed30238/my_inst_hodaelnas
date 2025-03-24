import 'package:eazifly/domain/entities/get_my_students.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_my_students_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetMyStudentsModel extends GetMyStudentsEntities{
  GetMyStudentsModel();

  factory GetMyStudentsModel.fromJson(Map<String, dynamic> json) =>
      _$GetMyStudentsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMyStudentsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetMyStudentDatumModel extends GetMySudentsDatumEntities{
  GetMyStudentDatumModel({required super.program, required super.student});

  factory GetMyStudentDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetMyStudentDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMyStudentDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetMyStudentProgramModel extends GetMyStudentsProgramEntities{
  GetMyStudentProgramModel();

  factory GetMyStudentProgramModel.fromJson(Map<String, dynamic> json) =>
      _$GetMyStudentProgramModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMyStudentProgramModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetMyStudentsSessionModel extends GetMyStudentsSessionsEntities{
  GetMyStudentsSessionModel();

  factory GetMyStudentsSessionModel.fromJson(Map<String, dynamic> json) =>
      _$GetMyStudentsSessionModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMyStudentsSessionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetMyStudentsSessionAssignmentModel extends GetMyStudentsSessionAssignmentEntities{
  GetMyStudentsSessionAssignmentModel();

  factory GetMyStudentsSessionAssignmentModel.fromJson(
          Map<String, dynamic> json) =>
      _$GetMyStudentsSessionAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetMyStudentsSessionAssignmentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StudenAssignmentModel extends StudentAssignmentsEntities{
  StudenAssignmentModel();

  factory StudenAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$StudenAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$StudenAssignmentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StudentModel extends StudentEntities{
  StudentModel();

  factory StudentModel.fromJson(Map<String, dynamic> json) =>
      _$StudentModelFromJson(json);

  Map<String, dynamic> toJson() => _$StudentModelToJson(this);
}

@JsonSerializable()
class FeedbackModel extends FeedbackEntities{
  FeedbackModel();

  factory FeedbackModel.fromJson(Map<String, dynamic> json) =>
      _$FeedbackModelFromJson(json);

  Map<String, dynamic> toJson() => _$FeedbackModelToJson(this);
}
