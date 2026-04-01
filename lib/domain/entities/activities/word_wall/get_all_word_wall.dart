import 'package:eazifly/data/models/activities_model/word_wall/get_all_word_wall_model.dart';
import 'package:eazifly/domain/entities/base_entity/paginated_response_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class GetAllWordWallEntity extends PaginatedResponseEntity {
  @JsonKey(name: "data")
  List<GetAllWordWallDatumModel>? data;



  GetAllWordWallEntity({
    this.data,
    super.status,
    super.message,
    super.meta,
    super.links,
  });
}

class GetAllWordWallDatumEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "iframe_url")
  String? iframeUrl;
  @JsonKey(name: "activity_id")
  String? activityId;
  @JsonKey(name: "activity_details")
  GetAllWordWallActivityDetailsModel? activityDetails;

  GetAllWordWallDatumEntity({
    this.id,
    this.title,
    this.iframeUrl,
    this.activityId,
    this.activityDetails,
  });
}

class GetAllWordWallActivityDetailsEntity {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "activity_type")
  String? activityType;

  GetAllWordWallActivityDetailsEntity({
    this.title,
    this.activityType,
  });
}

