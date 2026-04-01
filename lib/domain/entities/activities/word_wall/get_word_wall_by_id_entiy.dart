import 'package:eazifly/data/models/activities_model/word_wall/get_word_wall_by_id_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetWordWallByIdEntity {
  @JsonKey(name: "data")
  GetWordWallByIdDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetWordWallByIdEntity({
    this.data,
    this.status,
    this.message,
  });
}

class GetWordWallByIdDataEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "iframe_url")
  String? iframeUrl;
  @JsonKey(name: "activity_id")
  String? activityId;
  @JsonKey(name: "activity_details")
  GetWordWallByIdActivityDetailsModel? activityDetails;

  GetWordWallByIdDataEntity({
    this.id,
    this.title,
    this.iframeUrl,
    this.activityId,
    this.activityDetails,
  });
}

class GetWordWallByIdActivityDetailsEntity {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "activity_type")
  String? activityType;

  GetWordWallByIdActivityDetailsEntity({
    this.title,
    this.activityType,
  });
}