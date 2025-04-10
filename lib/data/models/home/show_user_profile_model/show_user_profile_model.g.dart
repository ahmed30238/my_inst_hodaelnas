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
      ..renewDate = json['renew_date'] == null
          ? null
          : DateTime.parse(json['renew_date'] as String)
      ..program = json['program'] == null
          ? null
          : UserProgramsModel.fromJson(json['program'] as Map<String, dynamic>);

Map<String, dynamic> _$UserProfileDataModelToJson(
        UserProfileDataModel instance) =>
    <String, dynamic>{
      'user': instance.user?.toJson(),
      'renew_date': instance.renewDate?.toIso8601String(),
      'program': instance.program?.toJson(),
    };

UserProgramsModel _$UserProgramsModelFromJson(Map<String, dynamic> json) =>
    UserProgramsModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..label = json['label'] as String?
      ..description = json['description'] as String?
      ..duration = (json['duration'] as num?)?.toInt()
      ..renew = json['renew'] as String?
      ..sessionType = json['session_type'] as String?
      ..relationType = json['relation_type'] as String?
      ..slug = json['slug'] as String?
      ..goals = json['goals'] as String?
      ..content = json['content'] as String?
      ..whyUs = json['why_us'] as String?
      ..limitUsers = json['limit_users'] as String?
      ..learningTrack = json['learning_track'] as String?
      ..installment = json['installment'] as String?
      ..category = json['category'] as String?
      ..currentSubscription = (json['current_subscription'] as num?)?.toInt()
      ..image = json['image']
      ..nextSession = json['next_session'] == null
          ? null
          : DateTime.parse(json['next_session'] as String)
      ..sessions = (json['sessions'] as List<dynamic>?)
          ?.map((e) =>
              UserProgramSessionModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$UserProgramsModelToJson(UserProgramsModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'label': instance.label,
      'description': instance.description,
      'duration': instance.duration,
      'renew': instance.renew,
      'session_type': instance.sessionType,
      'relation_type': instance.relationType,
      'slug': instance.slug,
      'goals': instance.goals,
      'content': instance.content,
      'why_us': instance.whyUs,
      'limit_users': instance.limitUsers,
      'learning_track': instance.learningTrack,
      'installment': instance.installment,
      'category': instance.category,
      'current_subscription': instance.currentSubscription,
      'image': instance.image,
      'next_session': instance.nextSession?.toIso8601String(),
      'sessions': instance.sessions?.map((e) => e.toJson()).toList(),
    };

UserProgramSessionModel _$UserProgramSessionModelFromJson(
        Map<String, dynamic> json) =>
    UserProgramSessionModel()
      ..id = (json['id'] as num?)?.toInt()
      ..instructor = json['instructor'] as String?
      ..user = json['user'] as String?
      ..meetingUrl = json['meeting_url'] as String?
      ..sessionDate = json['session_date'] == null
          ? null
          : DateTime.parse(json['session_date'] as String)
      ..sessionTime = json['session_time'] as String?
      ..sessionDatetime = json['session_datetime'] == null
          ? null
          : DateTime.parse(json['session_datetime'] as String)
      ..duration = (json['duration'] as num?)?.toInt()
      ..program = json['program'] as String?
      ..status = json['status'] as String?
      ..sessionAssignments = (json['session_assignments'] as List<dynamic>?)
          ?.map((e) =>
              ProgramSessionAssignmentModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$UserProgramSessionModelToJson(
        UserProgramSessionModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'instructor': instance.instructor,
      'user': instance.user,
      'meeting_url': instance.meetingUrl,
      'session_date': instance.sessionDate?.toIso8601String(),
      'session_time': instance.sessionTime,
      'session_datetime': instance.sessionDatetime?.toIso8601String(),
      'duration': instance.duration,
      'program': instance.program,
      'status': instance.status,
      'session_assignments':
          instance.sessionAssignments?.map((e) => e.toJson()).toList(),
    };

UserProgramSessionAssignmentModel _$UserProgramSessionAssignmentModelFromJson(
        Map<String, dynamic> json) =>
    UserProgramSessionAssignmentModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..text = json['text'] as String?
      ..deadline = json['deadline'] == null
          ? null
          : DateTime.parse(json['deadline'] as String)
      ..studenAssignment = (json['studen_assignment'] as List<dynamic>?)
          ?.map((e) => UserProgramStudenAssignmentModel.fromJson(
              e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$UserProgramSessionAssignmentModelToJson(
        UserProgramSessionAssignmentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'text': instance.text,
      'deadline': instance.deadline?.toIso8601String(),
      'studen_assignment':
          instance.studenAssignment?.map((e) => e.toJson()).toList(),
    };

UserProgramStudenAssignmentModel _$UserProgramStudenAssignmentModelFromJson(
        Map<String, dynamic> json) =>
    UserProgramStudenAssignmentModel()
      ..id = (json['id'] as num?)?.toInt()
      ..status = json['status'] as String?
      ..mark = (json['mark'] as num?)?.toInt()
      ..fileType = json['file_type'] as String?
      ..file = json['file'] as String?
      ..voiceNote = json['voice_note'] as String?
      ..instructorNote = json['instructor_note'] as String?
      ..instructorVoiceNote = json['instructor_voice_note'];

Map<String, dynamic> _$UserProgramStudenAssignmentModelToJson(
        UserProgramStudenAssignmentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'mark': instance.mark,
      'file_type': instance.fileType,
      'file': instance.file,
      'voice_note': instance.voiceNote,
      'instructor_note': instance.instructorNote,
      'instructor_voice_note': instance.instructorVoiceNote,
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
  ..bonus = (json['bonus'] as num?)?.toInt()
  ..age = (json['age'] as num?)?.toInt()
  ..feedback = (json['feedback'] as List<dynamic>?)
      ?.map((e) => FeedbackModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..token = json['token'];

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
    };

FeedbackModel _$FeedbackModelFromJson(Map<String, dynamic> json) =>
    FeedbackModel()
      ..id = (json['id'] as num?)?.toInt()
      ..instructor = json['instructor'] as String?
      ..user = json['user'] as String?
      ..feedback = json['feedback'] as String?;

Map<String, dynamic> _$FeedbackModelToJson(FeedbackModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'instructor': instance.instructor,
      'user': instance.user,
      'feedback': instance.feedback,
    };
