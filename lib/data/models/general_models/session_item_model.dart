import 'package:eazifly/data/models/general_models/status_model.dart';
import 'package:eazifly/data/models/general_models/taps_models/sessions_list_model.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/general_entities/taps_entities/session_item_entity.dart';

part 'session_item_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GeneralSessionItemModel extends GeneralSessionItemEntity {
  GeneralSessionItemModel();

  factory GeneralSessionItemModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralSessionItemModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralSessionItemModelToJson(this);
}
