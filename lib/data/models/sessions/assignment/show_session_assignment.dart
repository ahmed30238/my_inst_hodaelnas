import 'package:eazifly/domain/entities/get_session_assignment.dart';
import 'package:json_annotation/json_annotation.dart';
part 'show_session_assignment.g.dart';

@JsonSerializable(explicitToJson: true)
class GetSessionAssignmentModel extends GetSessionAssignmentEntities {
  GetSessionAssignmentModel();

  factory GetSessionAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$GetSessionAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetSessionAssignmentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetSessionAssignmentDataModel extends GetSessionAssignmentDataEntities {
  GetSessionAssignmentDataModel();

  factory GetSessionAssignmentDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetSessionAssignmentDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetSessionAssignmentDataModelToJson(this);
}
