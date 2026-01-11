import 'package:eazifly/data/models/general_models/pagination_model.dart';
import 'package:eazifly/domain/entities/activities/word_wall/get_all_word_wall.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_all_word_wall_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllWordWallModel extends GetAllWordWallEntity {
  GetAllWordWallModel();

  factory GetAllWordWallModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllWordWallModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllWordWallModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAllWordWallDatumModel extends GetAllWordWallDatumEntity {
  GetAllWordWallDatumModel();

  factory GetAllWordWallDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllWordWallDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllWordWallDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAllWordWallActivityDetailsModel extends GetAllWordWallActivityDetailsEntity {
  GetAllWordWallActivityDetailsModel();

  factory GetAllWordWallActivityDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllWordWallActivityDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllWordWallActivityDetailsModelToJson(this);
}