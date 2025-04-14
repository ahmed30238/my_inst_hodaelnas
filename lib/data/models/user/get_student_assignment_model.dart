import 'package:eazifly/domain/entities/get_student_assignment_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_student_assignment_model.g.dart';
@JsonSerializable(explicitToJson: true)
class GetStudentAssignmentModel extends GetStudentAssignmentEntities {
  GetStudentAssignmentModel();

  factory GetStudentAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$GetStudentAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetStudentAssignmentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetStudentAssignmentDatum extends GetStudentAssignmentDatumEntities {
  GetStudentAssignmentDatum();

  factory GetStudentAssignmentDatum.fromJson(Map<String, dynamic> json) =>
      _$GetStudentAssignmentDatumFromJson(json);

  Map<String, dynamic> toJson() => _$GetStudentAssignmentDatumToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetStudentAssignmentStudenAssignment
    extends GetStudentAssignmentStudenAssignmentEntities {
  GetStudentAssignmentStudenAssignment();

  factory GetStudentAssignmentStudenAssignment.fromJson(
          Map<String, dynamic> json) =>
      _$GetStudentAssignmentStudenAssignmentFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetStudentAssignmentStudenAssignmentToJson(this);
}
