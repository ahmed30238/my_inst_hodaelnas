import 'package:eazifly/data/models/chat_model/get_messages_model.dart';
import 'package:json_annotation/json_annotation.dart';

import 'get_session_content_using_session_id_entity.dart';

class GetMessagesEntities {
  @JsonKey(name: "data")
  List<GetMessagesDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  GetMessagesEntities({this.data, this.status, this.message});
}

class GetMessagesDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "chat_id", fromJson: customInt)
  int? chatId;
  @JsonKey(name: "sender_type")
  String? senderType;
  @JsonKey(name: "message")
  String? message;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "file_type")
  String? fileType;
  @JsonKey(name: "file")
  String? file;

  GetMessagesDatumEntities({
    this.id,
    this.chatId,
    this.senderType,
    this.message,
    this.createdAt,
    this.file,
    this.fileType,
  });
}
