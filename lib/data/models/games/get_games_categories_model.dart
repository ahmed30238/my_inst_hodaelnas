import 'package:eazifly/domain/entities/get_games_categories.dart';
import 'package:json_annotation/json_annotation.dart';

import '../general_models/pagination_model.dart';
import 'get_games_model.dart';

part 'get_games_categories_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetGamesCategoriesModel extends GetGamesCategoriesEntity {
  GetGamesCategoriesModel();

  factory GetGamesCategoriesModel.fromJson(Map<String, dynamic> json) =>
      _$GetGamesCategoriesModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetGamesCategoriesModelToJson(this);
}
