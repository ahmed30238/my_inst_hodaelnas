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
      ..name = json['name'] as String?
      ..email = json['email'] as String?
      ..phone = json['phone'] as String?
      ..whatsApp = json['whats_app'] as String?
      ..address = json['address'] as String?
      ..age = DataEntities.customInt(json['age'])
      ..gender = json['gender'] as String?
      ..canApproveQuestion = json['can_approve_question'] as String?
      ..image = json['image'] as String?
      ..specializations = (json['specializations'] as List<dynamic>?)
          ?.map((e) => Specialization.fromJson(e as Map<String, dynamic>))
          .toList()
      ..instructorPaymentMethodId =
          (json['instructor_payment_method_id'] as num?)?.toInt()
      ..token = json['token'] as String?
      ..links = (json['links'] as List<dynamic>?)
          ?.map((e) => HostLinksModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$LoginDataModelToJson(
  LoginDataModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name_en': instance.nameEn,
  'name_ar': instance.nameAr,
  'name': instance.name,
  'email': instance.email,
  'phone': instance.phone,
  'whats_app': instance.whatsApp,
  'address': instance.address,
  'age': instance.age,
  'gender': instance.gender,
  'can_approve_question': instance.canApproveQuestion,
  'image': instance.image,
  'specializations': instance.specializations?.map((e) => e.toJson()).toList(),
  'instructor_payment_method_id': instance.instructorPaymentMethodId,
  'token': instance.token,
  'links': instance.links?.map((e) => e.toJson()).toList(),
};

Specialization _$SpecializationFromJson(Map<String, dynamic> json) =>
    Specialization()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?;

Map<String, dynamic> _$SpecializationToJson(Specialization instance) =>
    <String, dynamic>{'id': instance.id, 'title': instance.title};

HostLinksModel _$HostLinksModelFromJson(Map<String, dynamic> json) =>
    HostLinksModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..icon = json['icon'] as String?
      ..type = json['type'] as String?
      ..link = json['link'] as String?;

Map<String, dynamic> _$HostLinksModelToJson(HostLinksModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'icon': instance.icon,
      'type': instance.type,
      'link': instance.link,
    };
