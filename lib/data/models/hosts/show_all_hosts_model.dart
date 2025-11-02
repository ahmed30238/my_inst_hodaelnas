import 'package:eazifly/domain/entities/show_all_hosts_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'show_all_hosts_model.g.dart';

@JsonSerializable(explicitToJson: true)
class ShowAllHostsModel extends ShowAllHostsEntities {
  ShowAllHostsModel();

  factory ShowAllHostsModel.fromJson(Map<String, dynamic> json) =>
      _$ShowAllHostsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ShowAllHostsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ShowAllHostsDatumModel extends ShowAllHostsDatumEntities {
  ShowAllHostsDatumModel();

  factory ShowAllHostsDatumModel.fromJson(Map<String, dynamic> json) =>
      _$ShowAllHostsDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$ShowAllHostsDatumModelToJson(this);
}
