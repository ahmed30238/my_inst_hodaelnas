import 'package:eazifly/domain/entities/add_instructor_new_host_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'add_instructor_new_host_model.g.dart';

@JsonSerializable(explicitToJson: true)
class AddInstructorNewHostModel extends AddInstructorNewHostEntities {
  AddInstructorNewHostModel();

  factory AddInstructorNewHostModel.fromJson(Map<String, dynamic> json) =>
      _$AddInstructorNewHostModelFromJson(json);

  Map<String, dynamic> toJson() => _$AddInstructorNewHostModelToJson(this);
}
