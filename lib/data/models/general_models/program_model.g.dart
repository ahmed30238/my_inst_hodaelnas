// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'program_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GeneralProgramModel _$GeneralProgramModelFromJson(Map<String, dynamic> json) =>
    GeneralProgramModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..label = json['label'] as String?
      ..description = json['description'] as String?
      ..duration = GeneralProgramEntities.customInt(json['duration'])
      ..specializationId = (json['specialization_id'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList()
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
      ..currentSubscription = GeneralProgramEntities.customInt(
        json['current_subscription'],
      )
      ..image = json['image'] as String?
      ..cover = json['cover'] as String?
      ..nextSession = json['next_session'] == null
          ? null
          : DateTime.parse(json['next_session'] as String)
      ..programType = json['program_type']
      ..numberOfSessions = (json['number_of_sessions'] as num?)?.toInt()
      ..instructurs = (json['instructurs'] as List<dynamic>?)
          ?.map(
            (e) =>
                GetProgramsInstructurModel.fromJson(e as Map<String, dynamic>),
          )
          .toList()
      ..specialFor = json['special_for'] as String?
      ..numberOfStudents = (json['number_of_students'] as num?)?.toInt()
      ..price = GeneralProgramEntities.customInt(json['price'])
      ..currency = json['currency'] as String?
      ..status = json['status'] == null
          ? null
          : GeneralStatusModel.fromJson(json['status'] as Map<String, dynamic>)
      ..host = json['host'] == null
          ? null
          : GetProgramsHostModel.fromJson(json['host'] as Map<String, dynamic>);

Map<String, dynamic> _$GeneralProgramModelToJson(
  GeneralProgramModel instance,
) => <String, dynamic>{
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
