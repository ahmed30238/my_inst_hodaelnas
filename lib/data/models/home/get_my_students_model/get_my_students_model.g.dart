// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_my_students_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMyStudentsModel _$GetMyStudentsModelFromJson(Map<String, dynamic> json) =>
    GetMyStudentsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map(
              (e) => GetMyStudentDatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetMyStudentsModelToJson(GetMyStudentsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetMyStudentDatumModel _$GetMyStudentDatumModelFromJson(
        Map<String, dynamic> json) =>
    GetMyStudentDatumModel(
      program: json['program'] == null
          ? null
          : GetMyStudentProgramModel.fromJson(
              json['program'] as Map<String, dynamic>),
      student: json['student'] == null
          ? null
          : StudentModel.fromJson(json['student'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$GetMyStudentDatumModelToJson(
        GetMyStudentDatumModel instance) =>
    <String, dynamic>{
      'student': instance.student?.toJson(),
      'program': instance.program?.toJson(),
    };

GetMyStudentProgramModel _$GetMyStudentProgramModelFromJson(
        Map<String, dynamic> json) =>
    GetMyStudentProgramModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..label = json['label'] as String?
      ..description = json['description'] as String?
      ..duration = json['duration'] as String?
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
      ..nextSession = json['next_session']
      ..sessions = (json['sessions'] as List<dynamic>?)
          ?.map((e) =>
              GetMyStudentsSessionModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..programType = json['program_type'] as String?
      ..specialFor = json['special_for'] as String?;

Map<String, dynamic> _$GetMyStudentProgramModelToJson(
        GetMyStudentProgramModel instance) =>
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
      'next_session': instance.nextSession,
      'sessions': instance.sessions?.map((e) => e.toJson()).toList(),
      'program_type': instance.programType,
      'special_for': instance.specialFor,
    };

GetMyStudentsSessionModel _$GetMyStudentsSessionModelFromJson(
        Map<String, dynamic> json) =>
    GetMyStudentsSessionModel()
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
      ..duration = json['duration'] as String?
      ..program = json['program'] as String?
      ..status = json['status'] as String?
      ..sessionAssignments = (json['session_assignments'] as List<dynamic>?)
          ?.map((e) => GetMyStudentsSessionAssignmentModel.fromJson(
              e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetMyStudentsSessionModelToJson(
        GetMyStudentsSessionModel instance) =>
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

GetMyStudentsSessionAssignmentModel
    _$GetMyStudentsSessionAssignmentModelFromJson(Map<String, dynamic> json) =>
        GetMyStudentsSessionAssignmentModel()
          ..id = (json['id'] as num?)?.toInt()
          ..title = json['title'] as String?
          ..text = json['text'] as String?
          ..deadline = json['deadline'] == null
              ? null
              : DateTime.parse(json['deadline'] as String)
          ..studenAssignment = (json['studen_assignment'] as List<dynamic>?)
              ?.map((e) =>
                  StudenAssignmentModel.fromJson(e as Map<String, dynamic>))
              .toList();

Map<String, dynamic> _$GetMyStudentsSessionAssignmentModelToJson(
        GetMyStudentsSessionAssignmentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'text': instance.text,
      'deadline': instance.deadline?.toIso8601String(),
      'studen_assignment':
          instance.studenAssignment?.map((e) => e.toJson()).toList(),
    };

StudenAssignmentModel _$StudenAssignmentModelFromJson(
        Map<String, dynamic> json) =>
    StudenAssignmentModel()
      ..id = (json['id'] as num?)?.toInt()
      ..status = json['status'] as String?
      ..mark = json['mark'] as String?
      ..userId = json['user_id'] as String?
      ..fileType = json['file_type'] as String?
      ..file = json['file'] as String?
      ..voiceNote = json['voice_note'] as String?
      ..instructorNote = json['instructor_note']
      ..instructorVoiceNote = json['instructor_voice_note'];

Map<String, dynamic> _$StudenAssignmentModelToJson(
        StudenAssignmentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'status': instance.status,
      'mark': instance.mark,
      'user_id': instance.userId,
      'file_type': instance.fileType,
      'file': instance.file,
      'voice_note': instance.voiceNote,
      'instructor_note': instance.instructorNote,
      'instructor_voice_note': instance.instructorVoiceNote,
    };

StudentModel _$StudentModelFromJson(Map<String, dynamic> json) => StudentModel()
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
  ..feedback = json['feedback'] as List<dynamic>?
  ..token = json['token']
  ..fcmToken = json['fcm_token'];

Map<String, dynamic> _$StudentModelToJson(StudentModel instance) =>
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
      'feedback': instance.feedback,
      'token': instance.token,
      'fcm_token': instance.fcmToken,
    };
