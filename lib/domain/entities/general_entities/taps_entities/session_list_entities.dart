import 'package:eazifly/domain/entities/base_entity/paginated_response_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../../data/models/general_models/session_item_model.dart';

class GeneralSessionsListEntity extends PaginatedResponseEntity {
  @JsonKey(name: "data")
  List<GeneralSessionItemModel>? data;

  GeneralSessionsListEntity({
    this.data,
    super.status,
    super.meta,
    super.links,
    super.message,
  });
}

class GeneralSessionsListUsersEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "user_name")
  String? userName;
  @JsonKey(name: "user_image")
  String? userImage;

  GeneralSessionsListUsersEntity({this.id, this.userName, this.userImage});
}
