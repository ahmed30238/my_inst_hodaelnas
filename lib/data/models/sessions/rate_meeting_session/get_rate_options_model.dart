import 'package:eazifly/domain/entities/get_rate_options_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'get_rate_options_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetRateOptionsModel extends GetRateOptionsEntity {
  GetRateOptionsModel();

  factory GetRateOptionsModel.fromJson(Map<String, dynamic> json) =>
      _$GetRateOptionsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetRateOptionsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetRateOptionsDatumModel extends GetRateOptionsDatumEntity {
  GetRateOptionsDatumModel();

  factory GetRateOptionsDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetRateOptionsDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetRateOptionsDatumModelToJson(this);
}
