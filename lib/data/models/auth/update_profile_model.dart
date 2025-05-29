import 'package:eazifly/domain/entities/update_profile_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'update_profile_model.g.dart';

@JsonSerializable(explicitToJson: true)
class UpdateProfileModel extends UpdateProfileEntity {
  UpdateProfileModel();

  factory UpdateProfileModel.fromJson(Map<String, dynamic> json) =>
      _$UpdateProfileModelFromJson(json);

  Map<String, dynamic> toJson() => _$UpdateProfileModelToJson(this);
}
