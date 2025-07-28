// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginModel _$LoginModelFromJson(Map<String, dynamic> json) => LoginModel()
  ..data = json['data'] == null
      ? null
      : LoginDataModel.fromJson(json['data'] as Map<String, dynamic>)
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?;

Map<String, dynamic> _$LoginModelToJson(LoginModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

LoginDataModel _$LoginDataModelFromJson(Map<String, dynamic> json) =>
    LoginDataModel()
      ..id = (json['id'] as num?)?.toInt()
      ..nameEn = json['name_en'] as String?
      ..nameAr = json['name_ar'] as String?
      ..phone = json['phone'] as String?
      ..whatsApp = json['whats_app'] as String?
      ..address = json['address'] as String?
      ..age = DataEnities.customInt(json['age'])
      ..gender = json['gender'] as String?
      ..canApproveQuestion = json['can_approve_question'] as String?
      ..image = json['image'] as String?
      ..specializations = (json['specializations'] as List<dynamic>?)
          ?.map((e) => Specialization.fromJson(e as Map<String, dynamic>))
          .toList()
      ..instructorPaymentMethodId =
          (json['instructor_payment_method_id'] as num?)?.toInt()
      ..token = json['token'] as String?;

Map<String, dynamic> _$LoginDataModelToJson(LoginDataModel instance) =>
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
      'specializations':
          instance.specializations?.map((e) => e.toJson()).toList(),
      'instructor_payment_method_id': instance.instructorPaymentMethodId,
      'token': instance.token,
    };

Specialization _$SpecializationFromJson(Map<String, dynamic> json) =>
    Specialization()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?;

Map<String, dynamic> _$SpecializationToJson(Specialization instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
    };
