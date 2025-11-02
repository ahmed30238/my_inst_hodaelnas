import 'package:json_annotation/json_annotation.dart';
import '../../../domain/entities/get_session_content_using_session_id_entity.dart';
import '../general_models/pagination_model.dart';
part 'get_session_content_using_session_id_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetSessionContentUsingSessionIdModel
    extends GetSessionContentUsingSessionIdEntity {
  GetSessionContentUsingSessionIdModel();

  factory GetSessionContentUsingSessionIdModel.fromJson(
    Map<String, dynamic> json,
  ) => _$GetSessionContentUsingSessionIdModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetSessionContentUsingSessionIdModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class SessionContentDatumModel extends SessionContentDatumEntity {
  SessionContentDatumModel();

  factory SessionContentDatumModel.fromJson(Map<String, dynamic> json) =>
      _$SessionContentDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$SessionContentDatumModelToJson(this);
}
