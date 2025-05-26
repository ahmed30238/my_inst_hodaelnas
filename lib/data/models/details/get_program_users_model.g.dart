// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_program_users_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetProgramUsersModel _$GetProgramUsersModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramUsersModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) =>
              GetProgramUsersDatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetProgramUsersModelToJson(
        GetProgramUsersModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetProgramUsersDatumModel _$GetProgramUsersDatumModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramUsersDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..firstName = json['first_name'] as String?
      ..lastName = json['last_name'] as String?
      ..userName = json['user_name'] as String?
      ..email = json['email'] as String?
      ..phone = json['phone'] as String?
      ..whatsApp = json['whats_app'] as String?
      ..image = json['image'] as String?
      ..gender = json['gender'] as String?
      ..parentName = json['parent_name']
      ..userCoupon = json['user_coupon'] as String?
      ..bonus = json['bonus'] as String?
      ..age = json['age'] as String?
      ..token = json['token']
      ..fcmToken = json['fcm_token']
      ..createdAt = json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String)
      ..lastActiveAt = json['last_active_at']
      ..renewData = json['renew_data']
      ..statusLabel = json['status_label'] == null
          ? null
          : GetProgramUsersStatusLabelModel.fromJson(
              json['status_label'] as Map<String, dynamic>)
      ..programs = (json['programs'] as List<dynamic>?)
          ?.map((e) =>
              GetProgramUsersProgramModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..chatId = (json['chat_id'] as num?)?.toInt();

Map<String, dynamic> _$GetProgramUsersDatumModelToJson(
        GetProgramUsersDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'first_name': instance.firstName,
      'last_name': instance.lastName,
      'user_name': instance.userName,
      'email': instance.email,
      'phone': instance.phone,
      'whats_app': instance.whatsApp,
      'image': instance.image,
      'gender': instance.gender,
      'parent_name': instance.parentName,
      'user_coupon': instance.userCoupon,
      'bonus': instance.bonus,
      'age': instance.age,
      'token': instance.token,
      'fcm_token': instance.fcmToken,
      'created_at': instance.createdAt?.toIso8601String(),
      'last_active_at': instance.lastActiveAt,
      'renew_data': instance.renewData,
      'status_label': instance.statusLabel?.toJson(),
      'programs': instance.programs?.map((e) => e.toJson()).toList(),
      'chat_id': instance.chatId,
    };

GetProgramUsersProgramModel _$GetProgramUsersProgramModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramUsersProgramModel()
      ..title = json['title'] as String?
      ..image = json['image'];

Map<String, dynamic> _$GetProgramUsersProgramModelToJson(
        GetProgramUsersProgramModel instance) =>
    <String, dynamic>{
      'title': instance.title,
      'image': instance.image,
    };

GetProgramUsersStatusLabelModel _$GetProgramUsersStatusLabelModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramUsersStatusLabelModel()
      ..label = json['label'] as String?
      ..color = json['color'] as String?;

Map<String, dynamic> _$GetProgramUsersStatusLabelModelToJson(
        GetProgramUsersStatusLabelModel instance) =>
    <String, dynamic>{
      'label': instance.label,
      'color': instance.color,
    };
