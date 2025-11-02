import 'package:eazifly/domain/entities/get_old_chats_entities.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../../domain/entities/general_entities/taps_entities/session_item_entity.dart';
part 'get_old_chats_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetOldChatsModel extends GetOldChatsEntities {
  GetOldChatsModel();

  factory GetOldChatsModel.fromJson(Map<String, dynamic> json) =>
      _$GetOldChatsModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetOldChatsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetOldChatsDatumModel extends GetOldChatsDatumEntities {
  GetOldChatsDatumModel();

  factory GetOldChatsDatumModel.fromJson(Map<String, dynamic> json) =>
      _$GetOldChatsDatumModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetOldChatsDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetOldChatsLatestMessageModel extends GetOldChatsLatestMessageEntities {


  GetOldChatsLatestMessageModel();

  factory GetOldChatsLatestMessageModel.fromJson(Map<String, dynamic> json) =>
      _$GetOldChatsLatestMessageModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetOldChatsLatestMessageModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetOldChatsParticipantModel extends GetOldChatsParticipantEntities {


  GetOldChatsParticipantModel();

  factory GetOldChatsParticipantModel.fromJson(Map<String, dynamic> json) =>
      _$GetOldChatsParticipantModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetOldChatsParticipantModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetOldChatsParticipantElementModel
    extends GetOldChatsParticipantElementEntity {
  GetOldChatsParticipantElementModel();

  factory GetOldChatsParticipantElementModel.fromJson(
      Map<String, dynamic> json,
      ) => _$GetOldChatsParticipantElementModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetOldChatsParticipantElementModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetOldChatsSenderModel extends GetOldChatsSenderEntity {
  GetOldChatsSenderModel();

  factory GetOldChatsSenderModel.fromJson(Map<String, dynamic> json) =>
      _$GetOldChatsSenderModelFromJson(json);

  Map<String, dynamic> toJson() => _$GetOldChatsSenderModelToJson(this);
}