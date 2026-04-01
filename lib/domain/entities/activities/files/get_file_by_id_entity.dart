import 'package:eazifly/data/models/activities_model/files/get_file_by_id_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetFileByIdEntity {
  @JsonKey(name: "data")
  GetFileByIdDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  GetFileByIdEntity({
    this.data,
    this.status,
    this.message,
  });
}

class GetFileByIdDataEntity {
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

  GetFileByIdDataEntity({
    this.id,
    this.activityId,
    this.fileName,
    this.fileType,
    this.fileUrl,
  });
}