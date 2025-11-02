import 'package:json_annotation/json_annotation.dart';
import '../../../domain/entities/get_games_entity.dart';
import '../general_models/pagination_model.dart';

part 'get_games_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetGamesModel extends GetGamesEntity {
  GetGamesModel();

  factory GetGamesModel.fromJson(Map<String, dynamic> json) =>
      _$GetGamesModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetGamesModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GamesDatumModel extends GameDatumEntity {
  GamesDatumModel();

  factory GamesDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GamesDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GamesDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GamesModel extends GamesEntity {
  GamesModel();

  factory GamesModel.fromJson(Map<String, dynamic> json) =>
      _$GamesModelFromJson(json);

  Map<String, dynamic> toJson() => _$GamesModelToJson(this);
}
