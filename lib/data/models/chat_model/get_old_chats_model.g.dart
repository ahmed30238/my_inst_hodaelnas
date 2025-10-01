// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_old_chats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetOldChatsModel _$GetOldChatsModelFromJson(Map<String, dynamic> json) =>
    GetOldChatsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map(
            (e) => GetOldChatsDatumModel.fromJson(e as Map<String, dynamic>),
          )
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetOldChatsModelToJson(GetOldChatsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetOldChatsDatumModel _$GetOldChatsDatumModelFromJson(
  Map<String, dynamic> json,
) => GetOldChatsDatumModel()
  ..id = (json['id'] as num?)?.toInt()
  ..type = json['type'] as String?
  ..participants = (json['participants'] as List<dynamic>?)
      ?.map(
        (e) => GetOldChatsParticipantElementModel.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList()
  ..participant1 = json['participant1'] == null
      ? null
      : GetOldChatsParticipantModel.fromJson(
          json['participant1'] as Map<String, dynamic>,
        )
  ..participant2 = json['participant2'] == null
      ? null
      : GetOldChatsParticipantModel.fromJson(
          json['participant2'] as Map<String, dynamic>,
        )
  ..createdAt = json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String)
  ..latestMessage = json['latest_message'] == null
      ? null
      : GetOldChatsLatestMessageModel.fromJson(
          json['latest_message'] as Map<String, dynamic>,
        );

Map<String, dynamic> _$GetOldChatsDatumModelToJson(
  GetOldChatsDatumModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'participants': instance.participants?.map((e) => e.toJson()).toList(),
  'participant1': instance.participant1?.toJson(),
  'participant2': instance.participant2?.toJson(),
  'created_at': instance.createdAt?.toIso8601String(),
  'latest_message': instance.latestMessage?.toJson(),
};

GetOldChatsLatestMessageModel _$GetOldChatsLatestMessageModelFromJson(
  Map<String, dynamic> json,
) => GetOldChatsLatestMessageModel()
  ..id = (json['id'] as num?)?.toInt()
  ..chatId = (json['chat_id'] as num?)?.toInt()
  ..senderType = json['sender_type'] as String?
  ..message = json['message'] as String?
  ..createdAt = json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String)
  ..file = json['file'] as String?
  ..fileType = json['file_type'] as String?
  ..sender = json['sender'] == null
      ? null
      : GetOldChatsSenderModel.fromJson(json['sender'] as Map<String, dynamic>);

Map<String, dynamic> _$GetOldChatsLatestMessageModelToJson(
  GetOldChatsLatestMessageModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'chat_id': instance.chatId,
  'sender_type': instance.senderType,
  'message': instance.message,
  'created_at': instance.createdAt?.toIso8601String(),
  'file': instance.file,
  'file_type': instance.fileType,
  'sender': instance.sender?.toJson(),
};

GetOldChatsParticipantModel _$GetOldChatsParticipantModelFromJson(
  Map<String, dynamic> json,
) => GetOldChatsParticipantModel()
  ..type = json['type'] as String?
  ..id = json['id'] as String?
  ..name = json['name'] as String?
  ..image = json['image'] as String?;

Map<String, dynamic> _$GetOldChatsParticipantModelToJson(
  GetOldChatsParticipantModel instance,
) => <String, dynamic>{
  'type': instance.type,
  'id': instance.id,
  'name': instance.name,
  'image': instance.image,
};

GetOldChatsParticipantElementModel _$GetOldChatsParticipantElementModelFromJson(
  Map<String, dynamic> json,
) => GetOldChatsParticipantElementModel()
  ..id = (json['id'] as num?)?.toInt()
  ..chatId = json['chat_id'] as String?
  ..participantType = json['participant_type'] as String?
  ..participantId = json['participant_id'] as String?
  ..participant = json['participant'] == null
      ? null
      : GetOldChatsSenderModel.fromJson(
          json['participant'] as Map<String, dynamic>,
        )
  ..createdAt = json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String)
  ..updatedAt = json['updated_at'] == null
      ? null
      : DateTime.parse(json['updated_at'] as String);

Map<String, dynamic> _$GetOldChatsParticipantElementModelToJson(
  GetOldChatsParticipantElementModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'chat_id': instance.chatId,
  'participant_type': instance.participantType,
  'participant_id': instance.participantId,
  'participant': instance.participant?.toJson(),
  'created_at': instance.createdAt?.toIso8601String(),
  'updated_at': instance.updatedAt?.toIso8601String(),
};

GetOldChatsSenderModel _$GetOldChatsSenderModelFromJson(
  Map<String, dynamic> json,
) => GetOldChatsSenderModel()
  ..id = (json['id'] as num?)?.toInt()
  ..name = json['name'] as String?
  ..image = json['image'] as String?;

Map<String, dynamic> _$GetOldChatsSenderModelToJson(
  GetOldChatsSenderModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'image': instance.image,
};
