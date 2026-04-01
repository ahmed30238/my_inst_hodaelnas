import 'package:eazifly/domain/entities/activities/files/get_file_by_id_entity.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_file_by_id_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetFileByIdModel extends GetFileByIdEntity {
  GetFileByIdModel();

  factory GetFileByIdModel.fromJson(Map<String, dynamic> json) =>
      _$GetFileByIdModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetFileByIdModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetFileByIdDataModel extends GetFileByIdDataEntity {
  GetFileByIdDataModel();

  factory GetFileByIdDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetFileByIdDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetFileByIdDataModelToJson(this);
}
