// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_program_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetProgramDetailsModel _$GetProgramDetailsModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramDetailsModel()
      ..data = json['data'] == null
          ? null
          : GetProgramDetailsDataModel.fromJson(
              json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetProgramDetailsModelToJson(
        GetProgramDetailsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

GetProgramDetailsDataModel _$GetProgramDetailsDataModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramDetailsDataModel()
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
      ..limitUsers = json['limit_users'] as String?
      ..whyUs = json['why_us'] as String?
      ..learningTrack = json['learning_track'] as String?
      ..programType = json['program_type'] as String?
      ..specialFor = json['special_for'] as String?
      ..installment = json['installment'] as String?
      ..category = json['category'] as String?
      ..image = json['image']
      ..specialization = json['specialization'] as String?
      ..numberOfStudents = (json['number of students'] as num?)?.toInt()
      ..users = (json['users'] as List<dynamic>?)
          ?.map((e) =>
              GetProgramDetailsUserModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetProgramDetailsDataModelToJson(
        GetProgramDetailsDataModel instance) =>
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
      'limit_users': instance.limitUsers,
      'why_us': instance.whyUs,
      'learning_track': instance.learningTrack,
      'program_type': instance.programType,
      'special_for': instance.specialFor,
      'installment': instance.installment,
      'category': instance.category,
      'image': instance.image,
      'specialization': instance.specialization,
      'number of students': instance.numberOfStudents,
      'users': instance.users?.map((e) => e.toJson()).toList(),
    };

GetProgramDetailsUserModel _$GetProgramDetailsUserModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramDetailsUserModel()
      ..id = (json['id'] as num?)?.toInt()
      ..name = json['name'] as String?
      ..email = json['email'] as String?
      ..image = json['image'] as String?;

Map<String, dynamic> _$GetProgramDetailsUserModelToJson(
        GetProgramDetailsUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'image': instance.image,
    };
