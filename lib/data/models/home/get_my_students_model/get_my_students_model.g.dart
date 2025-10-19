// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_my_students_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMyStudentsModel _$GetMyStudentsModelFromJson(Map<String, dynamic> json) =>
    GetMyStudentsModel()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?
      ..meta = json['meta'] == null
          ? null
          : GeneralMetaModel.fromJson(json['meta'] as Map<String, dynamic>)
      ..links = json['links'] == null
          ? null
          : GeneralLinksModel.fromJson(json['links'] as Map<String, dynamic>)
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => DatumModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetMyStudentsModelToJson(GetMyStudentsModel instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'meta': instance.meta?.toJson(),
      'links': instance.links?.toJson(),
      'data': instance.data?.map((e) => e.toJson()).toList(),
    };

DatumModel _$DatumModelFromJson(Map<String, dynamic> json) => DatumModel()
  ..student = json['student'] == null
      ? null
      : GeneralStudentModel.fromJson(json['student'] as Map<String, dynamic>)
  ..program = json['program'] == null
      ? null
      : GeneralProgramModel.fromJson(json['program'] as Map<String, dynamic>);

Map<String, dynamic> _$DatumModelToJson(DatumModel instance) =>
    <String, dynamic>{
      'student': instance.student?.toJson(),
      'program': instance.program?.toJson(),
    };

InstructurModel _$InstructurModelFromJson(Map<String, dynamic> json) =>
    InstructurModel()
      ..id = (json['id'] as num?)?.toInt()
      ..name = json['name'] as String?
      ..image = json['image'] as String?;

Map<String, dynamic> _$InstructurModelToJson(InstructurModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
    };

ProgramElementModel _$ProgramElementModelFromJson(Map<String, dynamic> json) =>
    ProgramElementModel()
      ..title = json['title'] as String?
      ..image = json['image'] as String?;

Map<String, dynamic> _$ProgramElementModelToJson(
  ProgramElementModel instance,
) => <String, dynamic>{'title': instance.title, 'image': instance.image};
