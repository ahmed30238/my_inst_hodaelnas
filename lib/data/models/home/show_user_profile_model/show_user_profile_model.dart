import 'package:eazifly/data/models/home/get_programs_model/get_programs_model.dart';
import 'package:eazifly/domain/entities/show_user_profile_entities.dart';
import 'package:json_annotation/json_annotation.dart';

part 'show_user_profile_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ShowUserProfileModel extends ShowUserProfileEntities {
  ShowUserProfileModel();

  factory ShowUserProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ShowUserProfileModelFromJson(json);

  Map<String, dynamic> toJson() => _$ShowUserProfileModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class UserProfileDataModel extends UserProfileDataEntities {
  UserProfileDataModel();

  factory UserProfileDataModel.fromJson(Map<String, dynamic> json) =>
      _$UserProfileDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserProfileDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class UserProgramsModel extends UserProgramEntities {
  UserProgramsModel();
  factory UserProgramsModel.fromJson(Map<String, dynamic> json) =>
      _$UserProgramsModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserProgramsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class UserProgramSessionModel extends UserProgramSessionEntities {
  UserProgramSessionModel();

  factory UserProgramSessionModel.fromJson(Map<String, dynamic> json) =>
      _$UserProgramSessionModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserProgramSessionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class UserProgramSessionAssignmentModel extends UserProgramSessionAssignmentEntities {
  UserProgramSessionAssignmentModel();

  factory UserProgramSessionAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$UserProgramSessionAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserProgramSessionAssignmentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class UserProgramStudenAssignmentModel extends UserProgramStudenAssignmentEntities {
  UserProgramStudenAssignmentModel();

  factory UserProgramStudenAssignmentModel.fromJson(Map<String, dynamic> json) =>
      _$UserProgramStudenAssignmentModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserProgramStudenAssignmentModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class UserModel extends UserEntities{
  UserModel();
  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class FeedbackModel extends FeedbackEntities{
  FeedbackModel();

  factory FeedbackModel.fromJson(Map<String, dynamic> json) =>
      _$FeedbackModelFromJson(json);

  Map<String, dynamic> toJson() => _$FeedbackModelToJson(this);
}
