import 'package:json_annotation/json_annotation.dart';
part 'get_my_sessions_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetMySessionsModel {
  GetMySessionsModel();

  factory GetMySessionsModel.fromJson(Map<String, dynamic> json) =>
      _$GetMySessionsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetMySessionsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SessionsDatumModel {
  SessionsDatumModel();

  factory SessionsDatumModel.fromJson(Map<String, dynamic> json) => _$SessionsDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$SessionsDatumModelToJson(this);
}
