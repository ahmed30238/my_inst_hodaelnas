// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_programs_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetProgramsModel _$GetProgramsModelFromJson(Map<String, dynamic> json) =>
    GetProgramsModel()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => GeneralProgramModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetProgramsModelToJson(GetProgramsModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data?.map((e) => e.toJson()).toList(),
    };

GetProgramsHostModel _$GetProgramsHostModelFromJson(
  Map<String, dynamic> json,
) => GetProgramsHostModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..icon = json['icon']
  ..type = json['type'] as String?
  ..link = json['link'];

Map<String, dynamic> _$GetProgramsHostModelToJson(
  GetProgramsHostModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'icon': instance.icon,
  'type': instance.type,
  'link': instance.link,
};

GetProgramsInstructurModel _$GetProgramsInstructurModelFromJson(
  Map<String, dynamic> json,
) => GetProgramsInstructurModel()
  ..id = (json['id'] as num?)?.toInt()
  ..name = json['name'] as String?
  ..image = json['image'] as String?;

Map<String, dynamic> _$GetProgramsInstructurModelToJson(
  GetProgramsInstructurModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'image': instance.image,
};
