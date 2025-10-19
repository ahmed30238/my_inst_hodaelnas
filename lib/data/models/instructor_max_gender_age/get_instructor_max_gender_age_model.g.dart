// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_instructor_max_gender_age_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetInstructorMaxGenderAgeModel _$GetInstructorMaxGenderAgeModelFromJson(
  Map<String, dynamic> json,
) => GetInstructorMaxGenderAgeModel()
  ..data = (json['data'] as List<dynamic>?)
      ?.map(
        (e) => GetInstructorMaxGenderAgeDatumModel.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList()
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?;

Map<String, dynamic> _$GetInstructorMaxGenderAgeModelToJson(
  GetInstructorMaxGenderAgeModel instance,
) => <String, dynamic>{
  'data': instance.data?.map((e) => e.toJson()).toList(),
  'status': instance.status,
  'message': instance.message,
};

GetInstructorMaxGenderAgeDatumModel
_$GetInstructorMaxGenderAgeDatumModelFromJson(Map<String, dynamic> json) =>
    GetInstructorMaxGenderAgeDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..gender = json['gender'] as String?
      ..from = json['from'] as String?
      ..to = json['to'] as String?;

Map<String, dynamic> _$GetInstructorMaxGenderAgeDatumModelToJson(
  GetInstructorMaxGenderAgeDatumModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'gender': instance.gender,
  'from': instance.from,
  'to': instance.to,
};
