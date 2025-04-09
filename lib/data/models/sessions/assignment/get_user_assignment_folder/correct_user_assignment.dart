import 'package:eazifly/domain/entities/correct_user_assignment_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'correct_user_assignment.g.dart';

@JsonSerializable(explicitToJson: true)
class CorrectUserAssignmentModel extends CorrectUserAssignmentEntities {
  CorrectUserAssignmentModel();

  factory CorrectUserAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$CorrectUserAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$CorrectUserAssignmentModelToJson(this);
}
