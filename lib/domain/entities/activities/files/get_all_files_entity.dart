import 'package:eazifly/data/models/activities_model/files/get_all_files_model.dart';
import 'package:eazifly/domain/entities/base_entity/paginated_response_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class GetAllFilesEntity extends PaginatedResponseEntity {
  @JsonKey(name: "data")
  List<GetAllFilesDatumModel>? data;


  GetAllFilesEntity({
    this.data,
    super.status,
    super.message,
    super.meta,
    super.links,
  });
}

class GetAllFilesDatumEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "activity_id")
  String? activityId;
  @JsonKey(name: "file_name")
  String? fileName;
  @JsonKey(name: "file_type")
  String? fileType;
  @JsonKey(name: "file_url")
  String? fileUrl;

  GetAllFilesDatumEntity({
    this.id,
    this.activityId,
    this.fileName,
    this.fileType,
    this.fileUrl,
  });
}