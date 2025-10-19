// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'show_instructor_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShowInstructorProfileModel _$ShowInstructorProfileModelFromJson(
  Map<String, dynamic> json,
) => ShowInstructorProfileModel()
  ..data = json['data'] == null
      ? null
      : ShowInstructorProfileDataModel.fromJson(
          json['data'] as Map<String, dynamic>,
        )
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?;

Map<String, dynamic> _$ShowInstructorProfileModelToJson(
  ShowInstructorProfileModel instance,
) => <String, dynamic>{
  'data': instance.data?.toJson(),
  'status': instance.status,
  'message': instance.message,
};

ShowInstructorProfileDataModel _$ShowInstructorProfileDataModelFromJson(
  Map<String, dynamic> json,
) => ShowInstructorProfileDataModel()
  ..id = (json['id'] as num?)?.toInt()
  ..nameEn = json['name_en'] as String?
  ..nameAr = json['name_ar'] as String?
  ..phone = json['phone'] as String?
  ..status = json['status'] == null
      ? null
      : ShowInstructorProfileStatusModel.fromJson(
          json['status'] as Map<String, dynamic>,
        )
  ..email = json['email'] as String?
  ..amountPerHour = json['amount_per_hour']
  ..whatsApp = json['whats_app'] as String?
  ..createdAt = json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String)
  ..address = json['address'] as String?
  ..age = json['age'] as String?
  ..experienceYears = json['experience_years'] as String?
  ..gender = json['gender'] as String?
  ..canApproveQuestion = json['can_approve_question'] as String?
  ..image = json['image'] as String?
  ..specializations = (json['specializations'] as List<dynamic>?)
      ?.map(
        (e) => ShowInstructorProfileSpecializationModel.fromJson(
          e as Map<String, dynamic>,
        ),
      )
      .toList()
  ..instructorPaymentMethodId = (json['instructor_payment_method_id'] as num?)
      ?.toInt()
  ..links = (json['links'] as List<dynamic>?)
      ?.map(
        (e) =>
            ShowInstructorProfileLinkModel.fromJson(e as Map<String, dynamic>),
      )
      .toList()
  ..token = json['token'];

Map<String, dynamic> _$ShowInstructorProfileDataModelToJson(
  ShowInstructorProfileDataModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name_en': instance.nameEn,
  'name_ar': instance.nameAr,
  'phone': instance.phone,
  'status': instance.status?.toJson(),
  'email': instance.email,
  'amount_per_hour': instance.amountPerHour,
  'whats_app': instance.whatsApp,
  'created_at': instance.createdAt?.toIso8601String(),
  'address': instance.address,
  'age': instance.age,
  'experience_years': instance.experienceYears,
  'gender': instance.gender,
  'can_approve_question': instance.canApproveQuestion,
  'image': instance.image,
  'specializations': instance.specializations?.map((e) => e.toJson()).toList(),
  'instructor_payment_method_id': instance.instructorPaymentMethodId,
  'links': instance.links?.map((e) => e.toJson()).toList(),
  'token': instance.token,
};

ShowInstructorProfileLinkModel _$ShowInstructorProfileLinkModelFromJson(
  Map<String, dynamic> json,
) => ShowInstructorProfileLinkModel()
  ..id = (json['id'] as num?)?.toInt()
  ..title = json['title'] as String?
  ..icon = json['icon']
  ..type = json['type'] as String?
  ..link = json['link'] as String?;

Map<String, dynamic> _$ShowInstructorProfileLinkModelToJson(
  ShowInstructorProfileLinkModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'icon': instance.icon,
  'type': instance.type,
  'link': instance.link,
};

ShowInstructorProfileSpecializationModel
_$ShowInstructorProfileSpecializationModelFromJson(Map<String, dynamic> json) =>
    ShowInstructorProfileSpecializationModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..createdAt = json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String)
      ..titleAr = json['title_ar'] as String?
      ..titleEn = json['title_en'] as String?;

Map<String, dynamic> _$ShowInstructorProfileSpecializationModelToJson(
  ShowInstructorProfileSpecializationModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'created_at': instance.createdAt?.toIso8601String(),
  'title_ar': instance.titleAr,
  'title_en': instance.titleEn,
};

ShowInstructorProfileStatusModel _$ShowInstructorProfileStatusModelFromJson(
  Map<String, dynamic> json,
) => ShowInstructorProfileStatusModel()
  ..label = json['label'] as String?
  ..key = json['key'] as String?
  ..color = json['color'] as String?;

Map<String, dynamic> _$ShowInstructorProfileStatusModelToJson(
  ShowInstructorProfileStatusModel instance,
) => <String, dynamic>{
  'label': instance.label,
  'key': instance.key,
  'color': instance.color,
};
