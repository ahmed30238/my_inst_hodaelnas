import 'package:eazifly/data/models/chat_model/get_old_chats_model.dart';
import 'package:eazifly/domain/entities/base_entity/base_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import 'general_entities/taps_entities/session_item_entity.dart';

class GetOldChatsEntities extends BaseResponseEntity {
  @JsonKey(name: "data")
  List<GetOldChatsDatumModel>? data;

  GetOldChatsEntities({this.data, super.status, super.message});
}

class GetOldChatsDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "participants")
  List<GetOldChatsParticipantElementModel>? participants;

  @JsonKey(name: "participant1")
  GetOldChatsParticipantModel? participant1;
  @JsonKey(name: "participant2")
  GetOldChatsParticipantModel? participant2;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "latest_message")
  GetOldChatsLatestMessageModel? latestMessage;

  GetOldChatsDatumEntities({
    this.id,
    this.participant1,
    this.participant2,
    this.createdAt,
    this.latestMessage,
    this.type,
    this.participants,
  });
}

class GetOldChatsLatestMessageEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "chat_id")
  int? chatId;
  @JsonKey(name: "sender_type")
  String? senderType;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "file")
  String? file;
  @JsonKey(name: "file_type")
  String? fileType;
  @JsonKey(name: "sender")
  GetOldChatsSenderModel? sender;

  GetOldChatsLatestMessageEntities({
    this.id,
    this.chatId,
    this.senderType,
    this.message,
    this.createdAt,
    this.file,
    this.fileType,
    this.sender,
  });
}

class GetOldChatsParticipantEntities {
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "id", fromJson: customInt)
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "image")
  String? image;

  GetOldChatsParticipantEntities({this.type, this.id, this.name, this.image});
}

class GetOldChatsSenderEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "image")
  String? image;

  GetOldChatsSenderEntity({this.id, this.name, this.image});
}

class GetOldChatsParticipantElementEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "chat_id", fromJson: customInt)
  int? chatId;
  @JsonKey(name: "participant_type")
  String? participantType;
  @JsonKey(name: "participant_id", fromJson: customInt)
  int? participantId;
  @JsonKey(name: "participant")
  GetOldChatsSenderModel? participant;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "updated_at")
  DateTime? updatedAt;

  GetOldChatsParticipantElementEntity({
    this.id,
    this.chatId,
    this.participantType,
    this.participantId,
    this.participant,
    this.createdAt,
    this.updatedAt,
  });
}
