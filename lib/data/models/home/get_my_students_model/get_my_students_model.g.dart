// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_my_students_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMyStudentsModel _$GetMyStudentsModelFromJson(Map<String, dynamic> json) =>
    GetMyStudentsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => DatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?
      ..meta = json['meta'] == null
          ? null
          : MetaModel.fromJson(json['meta'] as Map<String, dynamic>)
      ..links = json['links'] == null
          ? null
          : LinksModel.fromJson(json['links'] as Map<String, dynamic>);

Map<String, dynamic> _$GetMyStudentsModelToJson(GetMyStudentsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
      'meta': instance.meta?.toJson(),
      'links': instance.links?.toJson(),
    };

DatumModel _$DatumModelFromJson(Map<String, dynamic> json) => DatumModel()
  ..student = json['student'] == null
      ? null
      : StudentModel.fromJson(json['student'] as Map<String, dynamic>)
  ..program = json['program'] == null
      ? null
      : DatumProgramModel.fromJson(json['program'] as Map<String, dynamic>);

Map<String, dynamic> _$DatumModelToJson(DatumModel instance) =>
    <String, dynamic>{
      'student': instance.student?.toJson(),
      'program': instance.program?.toJson(),
    };

DatumProgramModel _$DatumProgramModelFromJson(Map<String, dynamic> json) =>
    DatumProgramModel()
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
      ..image = json['image'] as String?
      ..nextSession = json['next_session'] == null
          ? null
          : DateTime.parse(json['next_session'] as String)
      ..programType = json['program_type'] as String?
      ..numberOfSessions = (json['number_of_sessions'] as num?)?.toInt()
      ..instructurs = (json['instructurs'] as List<dynamic>?)
          ?.map((e) => InstructurModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..specialFor = json['special_for'] as String?
      ..numberOfStudents = (json['number_of_students'] as num?)?.toInt()
      ..price = json['price'] as String?
      ..currency = json['currency'] as String?;

Map<String, dynamic> _$DatumProgramModelToJson(DatumProgramModel instance) =>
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
      'program_type': instance.programType,
      'number_of_sessions': instance.numberOfSessions,
      'instructurs': instance.instructurs?.map((e) => e.toJson()).toList(),
      'special_for': instance.specialFor,
      'number_of_students': instance.numberOfStudents,
      'price': instance.price,
      'currency': instance.currency,
    };

InstructurModel _$InstructurModelFromJson(Map<String, dynamic> json) =>
    InstructurModel()
      ..id = (json['id'] as num?)?.toInt()
      ..name = json['name'] as String?
      ..image = json['image'] as String?;

Map<String, dynamic> _$InstructurModelToJson(InstructurModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
    };

StudentModel _$StudentModelFromJson(Map<String, dynamic> json) => StudentModel()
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
  ..bonus = json['bonus'] as String?
  ..childrens = (json['childrens'] as List<dynamic>?)
      ?.map((e) => StudentModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..age = json['age'] as String?
  ..token = json['token']
  ..isGuest = json['is_guest']
  ..fcmToken = json['fcm_token']
  ..createdAt = json['created_at'] == null
      ? null
      : DateTime.parse(json['created_at'] as String)
  ..lastActiveAt = json['last_active_at'] == null
      ? null
      : DateTime.parse(json['last_active_at'] as String)
  ..renewData = json['renew_data'] == null
      ? null
      : DateTime.parse(json['renew_data'] as String)
  ..statusLabel = json['status_label'] == null
      ? null
      : StatusLabelModel.fromJson(json['status_label'] as Map<String, dynamic>)
  ..programs = (json['programs'] as List<dynamic>?)
      ?.map((e) => ProgramElementModel.fromJson(e as Map<String, dynamic>))
      .toList()
  ..chatId = (json['chat_id'] as num?)?.toInt();

Map<String, dynamic> _$StudentModelToJson(StudentModel instance) =>
    <String, dynamic>{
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
      'childrens': instance.childrens?.map((e) => e.toJson()).toList(),
      'age': instance.age,
      'token': instance.token,
      'is_guest': instance.isGuest,
      'fcm_token': instance.fcmToken,
      'created_at': instance.createdAt?.toIso8601String(),
      'last_active_at': instance.lastActiveAt?.toIso8601String(),
      'renew_data': instance.renewData?.toIso8601String(),
      'status_label': instance.statusLabel?.toJson(),
      'programs': instance.programs?.map((e) => e.toJson()).toList(),
      'chat_id': instance.chatId,
    };

ProgramElementModel _$ProgramElementModelFromJson(Map<String, dynamic> json) =>
    ProgramElementModel()
      ..title = json['title'] as String?
      ..image = json['image'] as String?;

Map<String, dynamic> _$ProgramElementModelToJson(
  ProgramElementModel instance,
) => <String, dynamic>{'title': instance.title, 'image': instance.image};

StatusLabelModel _$StatusLabelModelFromJson(Map<String, dynamic> json) =>
    StatusLabelModel()
      ..label = json['label'] as String?
      ..color = json['color'] as String?;

Map<String, dynamic> _$StatusLabelModelToJson(StatusLabelModel instance) =>
    <String, dynamic>{'label': instance.label, 'color': instance.color};
