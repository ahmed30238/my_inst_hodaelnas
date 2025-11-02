import 'package:eazifly/domain/entities/show_instructor_profile_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'show_instructor_profile_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ShowInstructorProfileModel extends ShowInstructorProfileEntities {
  ShowInstructorProfileModel();

  factory ShowInstructorProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ShowInstructorProfileModelFromJson(json);

  Map<String, dynamic> toJson() => _$ShowInstructorProfileModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ShowInstructorProfileDataModel extends ShowInstructorProfileDataEntities {
  ShowInstructorProfileDataModel();

  factory ShowInstructorProfileDataModel.fromJson(Map<String, dynamic> json) =>
      _$ShowInstructorProfileDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$ShowInstructorProfileDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ShowInstructorProfileLinkModel extends ShowInstructorProfileLinkEntities {
  ShowInstructorProfileLinkModel();

  factory ShowInstructorProfileLinkModel.fromJson(Map<String, dynamic> json) =>
      _$ShowInstructorProfileLinkModelFromJson(json);

  Map<String, dynamic> toJson() => _$ShowInstructorProfileLinkModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ShowInstructorProfileSpecializationModel
    extends ShowInstructorProfileSpecializationEntities {
  ShowInstructorProfileSpecializationModel();

  factory ShowInstructorProfileSpecializationModel.fromJson(
    Map<String, dynamic> json,
  ) => _$ShowInstructorProfileSpecializationModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ShowInstructorProfileSpecializationModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ShowInstructorProfileStatusModel
    extends ShowInstructorProfileStatusEntities {
  ShowInstructorProfileStatusModel();

  factory ShowInstructorProfileStatusModel.fromJson(
    Map<String, dynamic> json,
  ) => _$ShowInstructorProfileStatusModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$ShowInstructorProfileStatusModelToJson(this);
}
