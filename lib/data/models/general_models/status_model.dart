import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/general_entities/status_entities.dart';

part 'status_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GeneralStatusModel extends GeneralStatusEntity {
  GeneralStatusModel();

  factory GeneralStatusModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralStatusModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralStatusModelToJson(this);
}
