import 'package:eazifly/data/models/general_models/pagination_model.dart';
import 'package:eazifly/domain/entities/activities/files/get_all_files_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_all_files_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAllFilesModel extends GetAllFilesEntity {
  GetAllFilesModel();

  factory GetAllFilesModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllFilesModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllFilesModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAllFilesDatumModel extends GetAllFilesDatumEntity {
  GetAllFilesDatumModel();

  factory GetAllFilesDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetAllFilesDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAllFilesDatumModelToJson(this);
}
