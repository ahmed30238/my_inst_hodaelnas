import 'package:json_annotation/json_annotation.dart';

import '../../data/models/details/get_user_reports_model.dart';
import '../../data/models/games/get_games_model.dart';

class GetGamesEntity {
  @JsonKey(name: "data")
  List<GamesDatumModel>? data;

  @JsonKey(name: "status")
  int? status;

  @JsonKey(name: "message")
  String? message;

  @JsonKey(name: "meta")
  MetaModel? meta;

  @JsonKey(name: "links")
  LinksModel? links;

  GetGamesEntity({
    this.data,
    this.status,
    this.message,
    this.meta,
    this.links,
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

  GameDatumEntity({
    this.id,
    this.category,
    this.title,
    this.iframeUrl,
  });
}

class GamesEntity {
  @JsonKey(name: "id")
  int? id;

  @JsonKey(name: "title")
  String? title;

  @JsonKey(name: "created_at")
  DateTime? createdAt;

  GamesEntity({
    this.id,
    this.title,
    this.createdAt,
  });
}