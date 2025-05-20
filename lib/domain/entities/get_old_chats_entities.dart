import 'package:eazifly/data/models/chat_model/get_old_chats_model.dart';
import 'package:json_annotation/json_annotation.dart';

class GetOldChatsEntities {
  @JsonKey(name: "data")
  List<GetOldChatsDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  GetOldChatsEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetOldChatsDatumEntities {
  @JsonKey(name: "id")
  int? id;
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
  GetOldChatsLatestMessageEntities({
    this.id,
    this.chatId,
    this.senderType,
    this.message,
  });
}

class GetOldChatsParticipantEntities {
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "id")
  String? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "image")
  String? image;
  GetOldChatsParticipantEntities({
    this.type,
    this.id,
    this.name,
    this.image,
  });
}
