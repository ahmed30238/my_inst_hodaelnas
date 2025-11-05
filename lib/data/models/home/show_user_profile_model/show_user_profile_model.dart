import 'package:eazifly/domain/entities/show_user_profile_entities.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../domain/entities/general_entities/taps_entities/session_item_entity.dart';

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
class FeedbackModel extends FeedbackEntities {
  FeedbackModel();

  factory FeedbackModel.fromJson(Map<String, dynamic> json) =>
      _$FeedbackModelFromJson(json);

  Map<String, dynamic> toJson() => _$FeedbackModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ShowUserProfileUserReportModel {
  ShowUserProfileUserReportModel();

  factory ShowUserProfileUserReportModel.fromJson(Map<String, dynamic> json) =>
      _$ShowUserProfileUserReportModelFromJson(json);

  Map<String, dynamic> toJson() => _$ShowUserProfileUserReportModelToJson(this);
}
