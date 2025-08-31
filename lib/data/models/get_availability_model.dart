import 'package:eazifly/domain/entities/get_availability_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_availability_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAvailabilityModel extends GetAvailabilityEntities {
  GetAvailabilityModel();

  factory GetAvailabilityModel.fromJson(Map<String, dynamic> json) {
    var processedJson = Map<String, dynamic>.from(json);

    if (json['data'] is List) {
      // If data is an empty list, convert it to null
      processedJson['data'] = null;
    }
    return _$GetAvailabilityModelFromJson(processedJson);
  }

  Map<String, dynamic> toJson() => _$GetAvailabilityModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAvailabilityDataModel extends GetAvailabilityDataEntities {
  GetAvailabilityDataModel();

  factory GetAvailabilityDataModel.fromJson(Map<String, dynamic> json) =>
      _$GetAvailabilityDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAvailabilityDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAvailabilityDayModel extends GetAvailabilityDayEntities {
  GetAvailabilityDayModel();

  factory GetAvailabilityDayModel.fromJson(Map<String, dynamic> json) =>
      _$GetAvailabilityDayModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetAvailabilityDayModelToJson(this);
}
