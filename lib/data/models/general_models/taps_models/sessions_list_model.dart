import 'package:json_annotation/json_annotation.dart';

import '../../../../domain/entities/general_entities/taps_entities/session_list_entities.dart';
import '../pagination_model.dart';
import '../session_item_model.dart';

part 'sessions_list_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GeneralSessionsListModel extends GeneralSessionsListEntity {
  GeneralSessionsListModel();

  factory GeneralSessionsListModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralSessionsListModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralSessionsListModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GeneralSessionsListUsersModel extends GeneralSessionsListUsersEntity {
  GeneralSessionsListUsersModel();

  factory GeneralSessionsListUsersModel.fromJson(Map<String, dynamic> json) =>
      _$GeneralSessionsListUsersModelFromJson(json);

  Map<String, dynamic> toJson() => _$GeneralSessionsListUsersModelToJson(this);
}
