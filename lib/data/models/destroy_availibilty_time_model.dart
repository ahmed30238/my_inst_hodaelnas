import 'package:eazifly/domain/entities/destroy_availability_time_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'destroy_availibilty_time_model.g.dart';

@JsonSerializable(explicitToJson: true)
class DestroyAvailabilityTimeModel extends DestroyAvailabilityTimeEntities {
  DestroyAvailabilityTimeModel();

  factory DestroyAvailabilityTimeModel.fromJson(Map<String, dynamic> json) =>
      _$DestroyAvailabilityTimeModelFromJson(json);

  Map<String, dynamic> toJson() => _$DestroyAvailabilityTimeModelToJson(this);
}
