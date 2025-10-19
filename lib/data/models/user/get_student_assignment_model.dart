import 'package:eazifly/domain/entities/get_student_assignment_entities.dart';
import 'package:json_annotation/json_annotation.dart';

import '../details/get_user_reports_model.dart';
part 'get_student_assignment_model.g.dart';
@JsonSerializable(explicitToJson: true)
class GetAssignmentsTapsModel extends GetAssignmentsTapsEntity {
  GetAssignmentsTapsModel();

  factory GetAssignmentsTapsModel.fromJson(Map<String, dynamic> json) =>
      _$GetAssignmentsTapsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAssignmentsTapsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAssignmentsTapsDatum extends GetStudentAssignmentDatumEntities {
  GetAssignmentsTapsDatum();

  factory GetAssignmentsTapsDatum.fromJson(Map<String, dynamic> json) =>
      _$GetAssignmentsTapsDatumFromJson(json);

  Map<String, dynamic> toJson() => _$GetAssignmentsTapsDatumToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAssignmentsTapsStudenAssignment
    extends GetStudentAssignmentStudenAssignmentEntities {
  GetAssignmentsTapsStudenAssignment();

  factory GetAssignmentsTapsStudenAssignment.fromJson(
          Map<String, dynamic> json) =>
      _$GetAssignmentsTapsStudenAssignmentFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetAssignmentsTapsStudenAssignmentToJson(this);
}
