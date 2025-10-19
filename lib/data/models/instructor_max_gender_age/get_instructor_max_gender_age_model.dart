import 'package:eazifly/domain/entities/get_instructor_max_gender_age_entities.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_instructor_max_gender_age_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetInstructorMaxGenderAgeModel extends GetInstructorMaxGenderAgeEntity {
  GetInstructorMaxGenderAgeModel();

  factory GetInstructorMaxGenderAgeModel.fromJson(Map<String, dynamic> json) =>
      _$GetInstructorMaxGenderAgeModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetInstructorMaxGenderAgeModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetInstructorMaxGenderAgeDatumModel
    extends GetInstructorMaxGenderAgeDatumEntity {
  GetInstructorMaxGenderAgeDatumModel();

  factory GetInstructorMaxGenderAgeDatumModel.fromJson(
    Map<String, dynamic> json,
  ) => _$GetInstructorMaxGenderAgeDatumModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetInstructorMaxGenderAgeDatumModelToJson(this);
}
