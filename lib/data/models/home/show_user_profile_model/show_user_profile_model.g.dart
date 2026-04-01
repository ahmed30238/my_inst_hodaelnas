// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'show_user_profile_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShowUserProfileModel _$ShowUserProfileModelFromJson(
  Map<String, dynamic> json,
) => ShowUserProfileModel()
  ..data = json['data'] == null
      ? null
      : UserProfileDataModel.fromJson(json['data'] as Map<String, dynamic>)
  ..status = (json['status'] as num?)?.toInt()
  ..message = json['message'] as String?;

Map<String, dynamic> _$ShowUserProfileModelToJson(
  ShowUserProfileModel instance,
) => <String, dynamic>{
  'data': instance.data?.toJson(),
  'status': instance.status,
  'message': instance.message,
};

UserProfileDataModel _$UserProfileDataModelFromJson(
  Map<String, dynamic> json,
) => UserProfileDataModel()
  ..user = json['user'] == null
      ? null
      : UserModel.fromJson(json['user'] as Map<String, dynamic>)
  ..userReports = (json['user_reports'] as List<dynamic>?)
      ?.map(
        (e) =>
            ShowUserProfileUserReportModel.fromJson(e as Map<String, dynamic>),
      )
      .toList()
  ..renewDate = json['renew_date'] as String?;

Map<String, dynamic> _$UserProfileDataModelToJson(
  UserProfileDataModel instance,
) => <String, dynamic>{
  'user': instance.user?.toJson(),
  'user_reports': instance.userReports?.map((e) => e.toJson()).toList(),
  'renew_date': instance.renewDate,
};

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel()
  ..id = (json['id'] as num?)?.toInt()
  ..firstName = json['first_name'] as String?
  ..lastName = json['last_name'] as String?
  ..userName = json['user_name'] as String?
  ..email = json['email'] as String?
  ..parentId = json['parent_id'] as String?
  ..phone = json['phone'] as String?
  ..whatsApp = json['whats_app'] as String?
  ..image = json['image'] as String?
  ..gender = json['gender'] as String?
  ..parentName = json['parent_name'] as String?
  ..userCoupon = json['user_coupon'] as String?
  ..bonus = customInt(json['bonus'])
  ..age = customInt(json['age'])
  ..token = json['token'] as String?
  ..isGuest = json['is_guest']
  ..fcmToken = json['fcm_token'] as String?
  ..createdAt = json['created_at'] as String?
  ..lastActiveAt = json['last_active_at'] as String?
  ..renewData = json['renew_data'] as String?
  ..expireDate = json['expire_date'] as String?
  ..show = json['show'] as String?
  ..chatId = json['chat_id']
  ..userSubscriptions = (json['user_subscriptions'] as List<dynamic>?)
      ?.map((e) => UserSubscriptionModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..childrens = json['childrens'] as List<dynamic>?
  ..instructorAssignedData = json['instructor_assiigned_data'] == null
      ? null
      : InstructorAssignedModel.fromJson(
          json['instructor_assiigned_data'] as Map<String, dynamic>,
        )
  ..statusLabel = json['status_label'] == null
      ? null
      : StatusLabelModel.fromJson(json['status_label'] as Map<String, dynamic>)
  ..programs = (json['programs'] as List<dynamic>?)
      ?.map((e) => UserProgramModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..programsSubscriptions = json['programs_subscriptions'] as List<dynamic>?
  ..nextSession = json['next_session'] == null
      ? null
      : NextSessionModel.fromJson(json['next_session'] as Map<String, dynamic>)
  ..feedback = (json['feedback'] as List<dynamic>?)
      ?.map((e) => FeedbackModel.fromJson(e as Map<String, dynamic>))
      .toList();

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'id': instance.id,
  'first_name': instance.firstName,
  'last_name': instance.lastName,
  'user_name': instance.userName,
  'email': instance.email,
  'parent_id': instance.parentId,
  'phone': instance.phone,
  'whats_app': instance.whatsApp,
  'image': instance.image,
  'gender': instance.gender,
  'parent_name': instance.parentName,
  'user_coupon': instance.userCoupon,
  'bonus': instance.bonus,
  'age': instance.age,
  'token': instance.token,
  'is_guest': instance.isGuest,
  'fcm_token': instance.fcmToken,
  'created_at': instance.createdAt,
  'last_active_at': instance.lastActiveAt,
  'renew_data': instance.renewData,
  'expire_date': instance.expireDate,
  'show': instance.show,
  'chat_id': instance.chatId,
  'user_subscriptions': instance.userSubscriptions
      ?.map((e) => e.toJson())
      .toList(),
  'childrens': instance.childrens,
  'instructor_assiigned_data': instance.instructorAssignedData?.toJson(),
  'status_label': instance.statusLabel?.toJson(),
  'programs': instance.programs?.map((e) => e.toJson()).toList(),
  'programs_subscriptions': instance.programsSubscriptions,
  'next_session': instance.nextSession?.toJson(),
  'feedback': instance.feedback?.map((e) => e.toJson()).toList(),
};

UserSubscriptionModel _$UserSubscriptionModelFromJson(
  Map<String, dynamic> json,
) => UserSubscriptionModel()
  ..userSubscriptionId = (json['user_subscription_id'] as num?)?.toInt()
  ..userSubscriptionStatus = json['user_subscription_status'] as String?
  ..subscriptionId = (json['subscription_id'] as num?)?.toInt()
  ..subscriptionStatus = json['subscription_status'] as String?;

Map<String, dynamic> _$UserSubscriptionModelToJson(
  UserSubscriptionModel instance,
) => <String, dynamic>{
  'user_subscription_id': instance.userSubscriptionId,
  'user_subscription_status': instance.userSubscriptionStatus,
  'subscription_id': instance.subscriptionId,
  'subscription_status': instance.subscriptionStatus,
};

InstructorAssignedModel _$InstructorAssignedModelFromJson(
  Map<String, dynamic> json,
) => InstructorAssignedModel()
  ..id = (json['id'] as num?)?.toInt()
  ..name = json['name'] as String?
  ..phone = json['phone'] as String?
  ..image = json['image'] as String?;

Map<String, dynamic> _$InstructorAssignedModelToJson(
  InstructorAssignedModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'phone': instance.phone,
  'image': instance.image,
};

StatusLabelModel _$StatusLabelModelFromJson(Map<String, dynamic> json) =>
    StatusLabelModel()
      ..label = json['label'] as String?
      ..color = json['color'] as String?
      ..key = json['key'] as String?;

Map<String, dynamic> _$StatusLabelModelToJson(StatusLabelModel instance) =>
    <String, dynamic>{
      'label': instance.label,
      'color': instance.color,
      'key': instance.key,
    };

UserProgramModel _$UserProgramModelFromJson(Map<String, dynamic> json) =>
    UserProgramModel()
      ..title = json['title'] as String?
      ..image = json['image'] as String?;

Map<String, dynamic> _$UserProgramModelToJson(UserProgramModel instance) =>
    <String, dynamic>{'title': instance.title, 'image': instance.image};

NextSessionModel _$NextSessionModelFromJson(Map<String, dynamic> json) =>
    NextSessionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..instructorId = json['instructor_id'] as String?
      ..sessionDatetime = json['session_datetime'] as String?
      ..duration = json['duration'] as String?
      ..meetingUrl = json['meeting_url'] as String?;

Map<String, dynamic> _$NextSessionModelToJson(NextSessionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'instructor_id': instance.instructorId,
      'session_datetime': instance.sessionDatetime,
      'duration': instance.duration,
      'meeting_url': instance.meetingUrl,
    };

FeedbackModel _$FeedbackModelFromJson(Map<String, dynamic> json) =>
    FeedbackModel()
      ..id = (json['id'] as num?)?.toInt()
      ..instructor = json['instructor'] as String?
      ..user = json['user'] as String?
      ..feedback = json['feedback'] as String?
      ..date = json['date'] == null
          ? null
          : DateTime.parse(json['date'] as String)
      ..isRead = json['is_read'] as bool?;

Map<String, dynamic> _$FeedbackModelToJson(FeedbackModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'instructor': instance.instructor,
      'user': instance.user,
      'feedback': instance.feedback,
      'date': instance.date?.toIso8601String(),
      'is_read': instance.isRead,
    };

ShowUserProfileUserReportModel _$ShowUserProfileUserReportModelFromJson(
  Map<String, dynamic> json,
) => ShowUserProfileUserReportModel()
  ..id = (json['id'] as num?)?.toInt()
  ..reportMakerType = json['report_maker_type'] as String?
  ..reportMakerName = json['report_maker_name'] as String?
  ..reportForType = json['report_for_type'] as String?
  ..reportForName = json['report_for_name'] as String?
  ..program = json['program'] as String?
  ..reportQuestion = json['report_question'] as String?
  ..reportQuestionAnswer = json['report_question_answer'] as String?;

Map<String, dynamic> _$ShowUserProfileUserReportModelToJson(
  ShowUserProfileUserReportModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'report_maker_type': instance.reportMakerType,
  'report_maker_name': instance.reportMakerName,
  'report_for_type': instance.reportForType,
  'report_for_name': instance.reportForName,
  'program': instance.program,
  'report_question': instance.reportQuestion,
  'report_question_answer': instance.reportQuestionAnswer,
};
