// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'instructor_availability_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InstructorAvailabilityModel _$InstructorAvailabilityModelFromJson(
        Map<String, dynamic> json) =>
    InstructorAvailabilityModel()
      ..data = json['data'] == null
          ? null
          : InstructorAvailabilityDataModel.fromJson(
              json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$InstructorAvailabilityModelToJson(
        InstructorAvailabilityModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

InstructorAvailabilityDataModel _$InstructorAvailabilityDataModelFromJson(
        Map<String, dynamic> json) =>
    InstructorAvailabilityDataModel()
      ..id = (json['id'] as num?)?.toInt()
      ..nameEn = json['name_en'] as String?
      ..nameAr = json['name_ar'] as String?
      ..phone = json['phone'] as String?
      ..whatsApp = json['whats_app'] as String?
      ..address = json['address'] as String?
      ..age = (json['age'] as num?)?.toInt()
      ..gender = json['gender'] as String?
      ..canApproveQuestion = json['can_approve_question'] as String?
      ..image = json['image'] as String?
      ..availabilityTime = (json['AvailabilityTime'] as List<dynamic>?)
          ?.map((e) => InstructorAvailabilityTimeModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..specializations = (json['specializations'] as List<dynamic>?)
          ?.map((e) =>
              InstructorSpecializationModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..token = json['token'];

Map<String, dynamic> _$InstructorAvailabilityDataModelToJson(
        InstructorAvailabilityDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_en': instance.nameEn,
      'name_ar': instance.nameAr,
      'phone': instance.phone,
      'whats_app': instance.whatsApp,
      'address': instance.address,
      'age': instance.age,
      'gender': instance.gender,
      'can_approve_question': instance.canApproveQuestion,
      'image': instance.image,
      'AvailabilityTime':
          instance.availabilityTime?.map((e) => e.toJson()).toList(),
      'specializations':
          instance.specializations?.map((e) => e.toJson()).toList(),
      'token': instance.token,
    };

InstructorAvailabilityTimeModel _$InstructorAvailabilityTimeModelFromJson(
        Map<String, dynamic> json) =>
    InstructorAvailabilityTimeModel()
      ..id = (json['id'] as num?)?.toInt()
      ..day = json['day'] as String?
      ..startTime = json['start_time'] as String?
      ..endTime = json['end_time'] as String?;

Map<String, dynamic> _$InstructorAvailabilityTimeModelToJson(
        InstructorAvailabilityTimeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'day': instance.day,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
    };

InstructorSpecializationModel _$InstructorSpecializationModelFromJson(
        Map<String, dynamic> json) =>
    InstructorSpecializationModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?;

Map<String, dynamic> _$InstructorSpecializationModelToJson(
        InstructorSpecializationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
    };
