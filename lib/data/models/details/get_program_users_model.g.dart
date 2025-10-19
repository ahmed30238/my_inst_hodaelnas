// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_program_users_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetProgramUsersModel _$GetProgramUsersModelFromJson(
  Map<String, dynamic> json,
) => GetProgramUsersModel()
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?
  ..meta = json['meta'] == null
      ? null
      : GeneralMetaModel.fromJson(json['meta'] as Map<String, dynamic>)
  ..links = json['links'] == null
      ? null
      : GeneralLinksModel.fromJson(json['links'] as Map<String, dynamic>)
  ..data = (json['data'] as List<dynamic>?)
      ?.map((e) => GeneralStudentModel.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$GetProgramUsersModelToJson(
  GetProgramUsersModel instance,
) => <String, dynamic>{
  'status': instance.status,
  'message': instance.message,
  'meta': instance.meta?.toJson(),
  'links': instance.links?.toJson(),
  'data': instance.data?.map((e) => e.toJson()).toList(),
};

GetProgramUsersProgramModel _$GetProgramUsersProgramModelFromJson(
  Map<String, dynamic> json,
) => GetProgramUsersProgramModel()
  ..title = json['title'] as String?
  ..image = json['image'] as String?;

Map<String, dynamic> _$GetProgramUsersProgramModelToJson(
  GetProgramUsersProgramModel instance,
) => <String, dynamic>{'title': instance.title, 'image': instance.image};
