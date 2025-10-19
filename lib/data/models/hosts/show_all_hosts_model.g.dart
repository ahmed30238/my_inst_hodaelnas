// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'show_all_hosts_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShowAllHostsModel _$ShowAllHostsModelFromJson(Map<String, dynamic> json) =>
    ShowAllHostsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map(
            (e) => ShowAllHostsDatumModel.fromJson(e as Map<String, dynamic>),
          )
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$ShowAllHostsModelToJson(ShowAllHostsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

ShowAllHostsDatumModel _$ShowAllHostsDatumModelFromJson(
  Map<String, dynamic> json,
) => ShowAllHostsDatumModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..icon = json['icon']
  ..type = json['type'] as String?
  ..link = json['link'];

Map<String, dynamic> _$ShowAllHostsDatumModelToJson(
  ShowAllHostsDatumModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'icon': instance.icon,
  'type': instance.type,
  'link': instance.link,
};
