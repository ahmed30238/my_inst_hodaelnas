import 'package:eazifly/data/models/general_models/pagination_model.dart';
import 'package:eazifly/domain/entities/activities/get_allactivities_entity.dart';
import 'package:eazifly/domain/entities/general_entities/pagination_entities.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_all_activities_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllActivitiesModel extends GetAllActivitiesEntity {
  GetAllActivitiesModel();

  factory GetAllActivitiesModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllActivitiesModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllActivitiesModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAllActivitiesDatumModel extends GetAllActivitiesDatumEntity {
  GetAllActivitiesDatumModel();

  factory GetAllActivitiesDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllActivitiesDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllActivitiesDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAllActivitiesLinksModel extends GeneralLinksEntity {
  GetAllActivitiesLinksModel();

  factory GetAllActivitiesLinksModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllActivitiesLinksModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllActivitiesLinksModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAllActivitiesMetaModel extends GeneralMetaEntity {
  GetAllActivitiesMetaModel();

  factory GetAllActivitiesMetaModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllActivitiesMetaModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllActivitiesMetaModelToJson(this);
}
