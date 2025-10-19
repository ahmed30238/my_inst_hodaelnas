// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessions_list_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GeneralSessionsListModel _$GeneralSessionsListModelFromJson(
  Map<String, dynamic> json,
) => GeneralSessionsListModel()
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?
  ..meta = json['meta'] == null
      ? null
      : GeneralMetaModel.fromJson(json['meta'] as Map<String, dynamic>)
  ..links = json['links'] == null
      ? null
      : GeneralLinksModel.fromJson(json['links'] as Map<String, dynamic>)
  ..data = (json['data'] as List<dynamic>?)
      ?.map((e) => GeneralSessionItemModel.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$GeneralSessionsListModelToJson(
  GeneralSessionsListModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'meta': instance.meta?.toJson(),
  'links': instance.links?.toJson(),
  'data': instance.data?.map((e) => e.toJson()).toList(),
};

GeneralSessionsListUsersModel _$GeneralSessionsListUsersModelFromJson(
  Map<String, dynamic> json,
) => GeneralSessionsListUsersModel()
  ..id = (json['id'] as num?)?.toInt()
  ..userName = json['user_name'] as String?
  ..userImage = json['user_image'] as String?;

Map<String, dynamic> _$GeneralSessionsListUsersModelToJson(
  GeneralSessionsListUsersModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'user_name': instance.userName,
  'user_image': instance.userImage,
};
