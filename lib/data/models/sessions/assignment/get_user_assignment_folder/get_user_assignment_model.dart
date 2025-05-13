import 'package:eazifly/domain/entities/get_user_assignment_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_user_assignment_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetUserAssignmentModel extends GetUserAssignmentEntities {
  GetUserAssignmentModel();

  factory GetUserAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserAssignmentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetUserAssignmentDatumModel extends GetUserAssignmentDatumEntities {
  GetUserAssignmentDatumModel();

  factory GetUserAssignmentDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetUserAssignmentDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetUserAssignmentDatumModelToJson(this);
}

