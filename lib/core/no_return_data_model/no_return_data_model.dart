import 'package:json_annotation/json_annotation.dart';
import 'no_return_data_entity.dart';

part 'no_return_data_model.g.dart';

@JsonSerializable(explicitToJson: true)
class NoReturnDataModel extends NoReturnDataEntity {
  const NoReturnDataModel();

  factory NoReturnDataModel.fromJson(Map<String, dynamic> json) =>
      _$NoReturnDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$NoReturnDataModelToJson(this);
}
