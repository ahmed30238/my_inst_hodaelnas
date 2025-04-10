import 'package:eazifly/domain/entities/update_session_assignment_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'update_assignment.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateSessionAssignmentModel extends UpdateSessionAssignmentEntities {
  UpdateSessionAssignmentModel();

  factory UpdateSessionAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateSessionAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateSessionAssignmentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class UpdateSessionAssignmentDataModel
    extends UpdateSessionAssignmentDataEntities {
  UpdateSessionAssignmentDataModel();

  factory UpdateSessionAssignmentDataModel.fromJson(
          Map<String, dynamic> json) =>
      _$UpdateSessionAssignmentDataModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$UpdateSessionAssignmentDataModelToJson(this);
}
