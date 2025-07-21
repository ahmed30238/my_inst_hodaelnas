// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_programs_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetProgramsModel _$GetProgramsModelFromJson(Map<String, dynamic> json) =>
    GetProgramsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map(
              (e) => GetProgramsDatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetProgramsModelToJson(GetProgramsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetProgramsDatumModel _$GetProgramsDatumModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramsDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..label = json['label'] as String?
      ..description = json['description'] as String?
      ..duration = GetProgramsDatumEntity.customInt(json['duration'])
      ..specializationId = json['specialization_id'] as String?
      ..renew = json['renew']
      ..sessionType = json['session_type']
      ..relationType = json['relation_type']
      ..slug = json['slug'] as String?
      ..goals = json['goals'] as String?
      ..content = json['content'] as String?
      ..whyUs = json['why_us'] as String?
      ..limitUsers = json['limit_users'] as String?
      ..learningTrack = json['learning_track'] as String?
      ..installment = json['installment'] as String?
      ..category = json['category'] as String?
      ..currentSubscription =
          GetProgramsDatumEntity.customInt(json['current_subscription'])
      ..image = json['image'] as String?
      ..cover = json['cover'] as String?
      ..nextSession = json['next_session'] == null
          ? null
          : DateTime.parse(json['next_session'] as String)
      ..programType = json['program_type']
      ..numberOfSessions = (json['number_of_sessions'] as num?)?.toInt()
      ..instructurs = (json['instructurs'] as List<dynamic>?)
          ?.map((e) =>
              GetProgramsInstructurModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..specialFor = json['special_for'] as String?
      ..numberOfStudents = (json['number_of_students'] as num?)?.toInt()
      ..price = json['price'] as String?
      ..currency = json['currency'] as String?
      ..status = json['status'] == null
          ? null
          : GetMySessionsStatusModel.fromJson(
              json['status'] as Map<String, dynamic>)
      ..host = json['host'] == null
          ? null
          : GetProgramsHostModel.fromJson(json['host'] as Map<String, dynamic>);

Map<String, dynamic> _$GetProgramsDatumModelToJson(
        GetProgramsDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'label': instance.label,
      'description': instance.description,
      'duration': instance.duration,
      'specialization_id': instance.specializationId,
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
      'cover': instance.cover,
      'next_session': instance.nextSession?.toIso8601String(),
      'program_type': instance.programType,
      'number_of_sessions': instance.numberOfSessions,
      'instructurs': instance.instructurs?.map((e) => e.toJson()).toList(),
      'special_for': instance.specialFor,
      'number_of_students': instance.numberOfStudents,
      'price': instance.price,
      'currency': instance.currency,
      'status': instance.status?.toJson(),
      'host': instance.host?.toJson(),
    };

GetProgramsHostModel _$GetProgramsHostModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramsHostModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..icon = json['icon']
      ..type = json['type'] as String?
      ..link = json['link'];

Map<String, dynamic> _$GetProgramsHostModelToJson(
        GetProgramsHostModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'icon': instance.icon,
      'type': instance.type,
      'link': instance.link,
    };

GetProgramsInstructurModel _$GetProgramsInstructurModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramsInstructurModel()
      ..id = (json['id'] as num?)?.toInt()
      ..name = json['name'] as String?
      ..image = json['image'] as String?;

Map<String, dynamic> _$GetProgramsInstructurModelToJson(
        GetProgramsInstructurModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
    };

GetProgramsStatusModel _$GetProgramsStatusModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramsStatusModel()
      ..label = json['label'] as String?
      ..color = json['color'] as String?
      ..key = json['key'] as String?;

Map<String, dynamic> _$GetProgramsStatusModelToJson(
        GetProgramsStatusModel instance) =>
    <String, dynamic>{
      'label': instance.label,
      'color': instance.color,
      'key': instance.key,
    };
