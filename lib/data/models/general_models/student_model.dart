import 'package:eazifly/data/models/general_models/status_model.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/general_entities/student_entities.dart';
import '../../../domain/entities/general_entities/taps_entities/session_item_entity.dart';
import '../home/get_my_students_model/get_my_students_model.dart';
import '../home/show_user_profile_model/show_user_profile_model.dart';

part 'student_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GeneralStudentModel extends GeneralStudentEntity {
  GeneralStudentModel();

  factory GeneralStudentModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralStudentModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralStudentModelToJson(this);
}
