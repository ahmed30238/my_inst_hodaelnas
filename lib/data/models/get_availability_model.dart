import 'package:eazifly/domain/entities/get_availability_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_availability_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAvailabilityModel extends GetAvailabilityEntities {
  GetAvailabilityModel();

  factory GetAvailabilityModel.fromJson(Map<String, dynamic> json) =>
      _$GetAvailabilityModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAvailabilityModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAvailabilityDatumModel extends GetAvailabilityDatumEntities {
  GetAvailabilityDatumModel();

  factory GetAvailabilityDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetAvailabilityDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAvailabilityDatumModelToJson(this);
}
