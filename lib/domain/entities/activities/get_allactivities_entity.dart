import 'package:eazifly/data/models/activities_model/get_all_activities_model.dart';
import 'package:eazifly/domain/entities/base_entity/paginated_response_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class GetAllActivitiesEntity extends PaginatedResponseEntity {
  @JsonKey(name: "data")
  List<GetAllActivitiesDatumModel>? data;

  GetAllActivitiesEntity({
    this.data,
    super.status,
    super.message,
    super.meta,
    super.links,
  });
}

class GetAllActivitiesDatumEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "activity_type")
  String? activityType;
  @JsonKey(name: "folder_id")
  String? folderId;

  GetAllActivitiesDatumEntity({
    this.id,
    this.title,
    this.activityType,
    this.folderId,
  });
}
