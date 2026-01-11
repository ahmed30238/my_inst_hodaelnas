import 'package:eazifly/domain/entities/activities/word_wall/get_word_wall_by_id_entiy.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_word_wall_by_id_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetWordWallByIdModel extends GetWordWallByIdEntity {
  GetWordWallByIdModel();

  factory GetWordWallByIdModel.fromJson(Map<String, dynamic> json) =>
      _$GetWordWallByIdModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetWordWallByIdModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetWordWallByIdDataModel extends GetWordWallByIdDataEntity {
  GetWordWallByIdDataModel();

  factory GetWordWallByIdDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetWordWallByIdDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetWordWallByIdDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetWordWallByIdActivityDetailsModel extends GetWordWallByIdActivityDetailsEntity {
  GetWordWallByIdActivityDetailsModel();

  factory GetWordWallByIdActivityDetailsModel.fromJson(Map<String, dynamic> json) =>
      _$GetWordWallByIdActivityDetailsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetWordWallByIdActivityDetailsModelToJson(this);
}