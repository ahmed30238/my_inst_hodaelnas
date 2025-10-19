import 'package:json_annotation/json_annotation.dart';

import '../../../../domain/entities/general_entities/taps_entities/assignments_entity.dart';
import '../pagination_model.dart';

part 'assignments_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GeneralAssignmentsListModel extends GeneralAssignmentsListEntity {
  GeneralAssignmentsListModel();

  factory GeneralAssignmentsListModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralAssignmentsListModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralAssignmentsListModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GeneralAssignmentsListDatum extends GeneralAssignmentsListDatumEntities {
  GeneralAssignmentsListDatum();

  factory GeneralAssignmentsListDatum.fromJson(Map<String, dynamic> json) =>
      _$GeneralAssignmentsListDatumFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralAssignmentsListDatumToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GeneralAssignmentsListStudentAssignment
    extends GeneralAssignmentStudentAssignmentEntity {
  GeneralAssignmentsListStudentAssignment();

  factory GeneralAssignmentsListStudentAssignment.fromJson(
    Map<String, dynamic> json,
  ) => _$GeneralAssignmentsListStudentAssignmentFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GeneralAssignmentsListStudentAssignmentToJson(this);
}
