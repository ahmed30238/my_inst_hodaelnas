// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_session_content_using_session_id_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetSessionContentUsingSessionIdModel
_$GetSessionContentUsingSessionIdModelFromJson(Map<String, dynamic> json) =>
    GetSessionContentUsingSessionIdModel()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?
      ..meta = json['meta'] == null
          ? null
          : GeneralMetaModel.fromJson(json['meta'] as Map<String, dynamic>)
      ..links = json['links'] == null
          ? null
          : GeneralLinksModel.fromJson(json['links'] as Map<String, dynamic>)
      ..data = (json['data'] as List<dynamic>?)
          ?.map(
            (e) => SessionContentDatumModel.fromJson(e as Map<String, dynamic>),
          )
          .toList();

Map<String, dynamic> _$GetSessionContentUsingSessionIdModelToJson(
  GetSessionContentUsingSessionIdModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'meta': instance.meta?.toJson(),
  'links': instance.links?.toJson(),
  'data': instance.data?.map((e) => e.toJson()).toList(),
};

SessionContentDatumModel _$SessionContentDatumModelFromJson(
  Map<String, dynamic> json,
) => SessionContentDatumModel()
  ..id = (json['id'] as num?)?.toInt()
  ..programId = (json['program_id'] as num?)?.toInt()
  ..program = json['program'] as String?
  ..title = json['title'] as String?
  ..description = json['description'] as String?
  ..duration = customInt(json['duration'])
  ..type = json['type'] as String?
  ..sort = json['sort'] as String?
  ..checked = json['checked'] as bool?
  ..createdAt = json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String);

Map<String, dynamic> _$SessionContentDatumModelToJson(
  SessionContentDatumModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'program_id': instance.programId,
  'program': instance.program,
  'title': instance.title,
  'description': instance.description,
  'duration': instance.duration,
  'type': instance.type,
  'sort': instance.sort,
  'checked': instance.checked,
  'created_at': instance.createdAt?.toIso8601String(),
};
