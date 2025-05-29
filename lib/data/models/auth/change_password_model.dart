// change_password_model.dart

import 'package:eazifly/domain/entities/change_password_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'change_password_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ChangePasswordModel extends ChangePasswordEntity {
  ChangePasswordModel();

  factory ChangePasswordModel.fromJson(Map<String, dynamic> json) =>
      _$ChangePasswordModelFromJson(json);

  Map<String, dynamic> toJson() => _$ChangePasswordModelToJson(this);
}
