import 'package:eazifly/domain/entities/get_home_quizzes_entities.dart';
import 'package:eazifly/domain/entities/get_my_sessions.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_my_sessions_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetMySessionsModel extends GetMySessionsEntity {
  GetMySessionsModel();

  factory GetMySessionsModel.fromJson(Map<String, dynamic> json) =>
      _$GetMySessionsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMySessionsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetMySessionsSessionsDatumModel extends GetMySessionsSessionsDatum {
  GetMySessionsSessionsDatumModel();

  factory GetMySessionsSessionsDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetMySessionsSessionsDatumModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetMySessionsSessionsDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetMySessionsStatusModel extends GetMySessionsStatus {
  GetMySessionsStatusModel();

  factory GetMySessionsStatusModel.fromJson(Map<String, dynamic> json) =>
      _$GetMySessionsStatusModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMySessionsStatusModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetMySessionsUsersModel extends GetMySessionsUsers {
  GetMySessionsUsersModel();

  factory GetMySessionsUsersModel.fromJson(Map<String, dynamic> json) =>
      _$GetMySessionsUsersModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMySessionsUsersModelToJson(this);
}
@JsonSerializable(explicitToJson: true)
class GetMySessionsLinksModel extends LinksEntity {
  GetMySessionsLinksModel();

  factory GetMySessionsLinksModel.fromJson(Map<String, dynamic> json) =>
      _$GetMySessionsLinksModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMySessionsLinksModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetMySessionsMetaModel extends MetaEntity {
  GetMySessionsMetaModel();

  factory GetMySessionsMetaModel.fromJson(Map<String, dynamic> json) =>
      _$GetMySessionsMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMySessionsMetaModelToJson(this);
}