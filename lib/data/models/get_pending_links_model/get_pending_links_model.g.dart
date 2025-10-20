// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_pending_links_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetPendingLinksModel _$GetPendingLinksModelFromJson(
  Map<String, dynamic> json,
) => GetPendingLinksModel()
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
        (e) => GetPendingLinksDatumModel.fromJson(e as Map<String, dynamic>),
      )
      .toList();

Map<String, dynamic> _$GetPendingLinksModelToJson(
  GetPendingLinksModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'meta': instance.meta?.toJson(),
  'links': instance.links?.toJson(),
  'data': instance.data?.map((e) => e.toJson()).toList(),
};

GetPendingLinksDatumModel _$GetPendingLinksDatumModelFromJson(
  Map<String, dynamic> json,
) => GetPendingLinksDatumModel()
  ..id = (json['id'] as num?)?.toInt()
  ..link = json['link'] as String?
  ..instructorName = json['instructor_name'] as String?
  ..instructorImage = json['instructor_image'] as String?
  ..instructorEmail = json['instructor_email'] as String?
  ..meetingTitle = json['title'] as String?
  ..instructorPhone = json['instructor_phone'] as String?
  ..status = json['status'] as String?;

Map<String, dynamic> _$GetPendingLinksDatumModelToJson(
  GetPendingLinksDatumModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'link': instance.link,
  'instructor_name': instance.instructorName,
  'instructor_image': instance.instructorImage,
  'instructor_email': instance.instructorEmail,
  'title': instance.meetingTitle,
  'instructor_phone': instance.instructorPhone,
  'status': instance.status,
};
