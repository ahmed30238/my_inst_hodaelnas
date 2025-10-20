import 'package:json_annotation/json_annotation.dart';
import '../../../domain/entities/get_pending_links_entity.dart';
import '../general_models/pagination_model.dart';

part 'get_pending_links_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetPendingLinksModel extends GetPendingLinksEntity {
  GetPendingLinksModel();

  factory GetPendingLinksModel.fromJson(Map<String, dynamic> json) =>
      _$GetPendingLinksModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetPendingLinksModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetPendingLinksDatumModel extends GetPendingLinksDatumEntity {
  GetPendingLinksDatumModel();

  factory GetPendingLinksDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetPendingLinksDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetPendingLinksDatumModelToJson(this);
}
