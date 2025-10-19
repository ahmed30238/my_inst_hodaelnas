import 'package:eazifly/domain/entities/base_entity/paginated_response_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../data/models/games/get_games_model.dart';

class GetGamesEntity extends PaginatedResponseEntity {
  @JsonKey(name: "data")
  List<GamesDatumModel>? data;

  GetGamesEntity({
    this.data,
    super.status,
    super.message,
    super.meta,
    super.links,
  });
}

class GameDatumEntity {
  @JsonKey(name: "id")
  int? id;

  @JsonKey(name: "category")
  GamesModel? category;

  @JsonKey(name: "title")
  String? title;

  @JsonKey(name: "iframe_url")
  String? iframeUrl;

  GameDatumEntity({this.id, this.category, this.title, this.iframeUrl});
}

class GamesEntity {
  @JsonKey(name: "id")
  int? id;

  @JsonKey(name: "title")
  String? title;

  @JsonKey(name: "created_at")
  DateTime? createdAt;

  GamesEntity({this.id, this.title, this.createdAt});
}
