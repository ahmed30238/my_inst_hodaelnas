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
class UserModel extends UserEntities {
  UserModel();

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class UserSubscriptionModel extends UserSubscriptionEntities {
  UserSubscriptionModel();

  factory UserSubscriptionModel.fromJson(Map<String, dynamic> json) =>
      _$UserSubscriptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserSubscriptionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class InstructorAssignedModel extends InstructorAssignedEntities {
  InstructorAssignedModel();

  factory InstructorAssignedModel.fromJson(Map<String, dynamic> json) =>
      _$InstructorAssignedModelFromJson(json);

  Map<String, dynamic> toJson() => _$InstructorAssignedModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class StatusLabelModel extends StatusLabelEntities {
  StatusLabelModel();

  factory StatusLabelModel.fromJson(Map<String, dynamic> json) =>
      _$StatusLabelModelFromJson(json);

  Map<String, dynamic> toJson() => _$StatusLabelModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class UserProgramModel extends UserProgramEntities {
  UserProgramModel();

  factory UserProgramModel.fromJson(Map<String, dynamic> json) =>
      _$UserProgramModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserProgramModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class NextSessionModel extends NextSessionEntities {
  NextSessionModel();

  factory NextSessionModel.fromJson(Map<String, dynamic> json) =>
      _$NextSessionModelFromJson(json);

  Map<String, dynamic> toJson() => _$NextSessionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class FeedbackModel extends FeedbackEntities {
  FeedbackModel();

  factory FeedbackModel.fromJson(Map<String, dynamic> json) =>
      _$FeedbackModelFromJson(json);

  Map<String, dynamic> toJson() => _$FeedbackModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ShowUserProfileUserReportModel extends ShowUserProfileUserReportEntities {
  ShowUserProfileUserReportModel();

  factory ShowUserProfileUserReportModel.fromJson(Map<String, dynamic> json) =>
      _$ShowUserProfileUserReportModelFromJson(json);

  Map<String, dynamic> toJson() => _$ShowUserProfileUserReportModelToJson(this);
}