// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'show_user_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShowUserProfileModel _$ShowUserProfileModelFromJson(
        Map<String, dynamic> json) =>
    ShowUserProfileModel()
      ..data = json['data'] == null
          ? null
          : UserProfileDataModel.fromJson(json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$ShowUserProfileModelToJson(
        ShowUserProfileModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

UserProfileDataModel _$UserProfileDataModelFromJson(
        Map<String, dynamic> json) =>
    UserProfileDataModel()
      ..user = json['user'] == null
          ? null
          : UserModel.fromJson(json['user'] as Map<String, dynamic>)
      ..userReports = (json['user_reports'] as List<dynamic>?)
          ?.map((e) => ShowUserProfileUserReportModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..renewDate = json['renew_date'] == null
          ? null
          : DateTime.parse(json['renew_date'] as String);

Map<String, dynamic> _$UserProfileDataModelToJson(
        UserProfileDataModel instance) =>
    <String, dynamic>{
      'user': instance.user?.toJson(),
      'user_reports': instance.userReports?.map((e) => e.toJson()).toList(),
      'renew_date': instance.renewDate?.toIso8601String(),
    };

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel()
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
  ..feedback = (json['feedback'] as List<dynamic>?)
      ?.map((e) => FeedbackModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..token = json['token']
  ..fcmToken = json['fcm_token'];

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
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
      'feedback': instance.feedback?.map((e) => e.toJson()).toList(),
      'token': instance.token,
      'fcm_token': instance.fcmToken,
    };

FeedbackModel _$FeedbackModelFromJson(Map<String, dynamic> json) =>
    FeedbackModel()
      ..id = (json['id'] as num?)?.toInt()
      ..instructor = json['instructor'] as String?
      ..user = json['user'] as String?
      ..feedback = json['feedback'] as String?
      ..date = json['date']
      ..isRead = json['is_read'] as bool?;

Map<String, dynamic> _$FeedbackModelToJson(FeedbackModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'instructor': instance.instructor,
      'user': instance.user,
      'feedback': instance.feedback,
      'date': instance.date,
      'is_read': instance.isRead,
    };

ShowUserProfileUserReportModel _$ShowUserProfileUserReportModelFromJson(
        Map<String, dynamic> json) =>
    ShowUserProfileUserReportModel();

Map<String, dynamic> _$ShowUserProfileUserReportModelToJson(
        ShowUserProfileUserReportModel instance) =>
    <String, dynamic>{};
