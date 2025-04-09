import 'package:eazifly/domain/entities/post_session_assignment_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'store_assignment.g.dart';

@JsonSerializable(explicitToJson: true)
class PostSessionAssignmentModel extends PostSessionAssignmentEntities {
  PostSessionAssignmentModel();

  factory PostSessionAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$PostSessionAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostSessionAssignmentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PostSessionAssignmentDataModel extends PostSessionAssignmentDataEntities{


  PostSessionAssignmentDataModel();

  factory PostSessionAssignmentDataModel.fromJson(Map<String, dynamic> json) =>
      _$PostSessionAssignmentDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostSessionAssignmentDataModelToJson(this);
}
