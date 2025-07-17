// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_session_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetSessionDetailsModel _$GetSessionDetailsModelFromJson(
        Map<String, dynamic> json) =>
    GetSessionDetailsModel()
      ..data = json['data'] == null
          ? null
          : GetSessionDetailsDataModel.fromJson(
              json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetSessionDetailsModelToJson(
        GetSessionDetailsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

GetSessionDetailsDataModel _$GetSessionDetailsDataModelFromJson(
        Map<String, dynamic> json) =>
    GetSessionDetailsDataModel()
      ..id = (json['id'] as num?)?.toInt()
      ..instructor = json['instructor'] as String?
      ..users = (json['users'] as List<dynamic>?)
          ?.map((e) =>
              GetSessionDetailsUserModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..meetingUrl = json['meeting_url'] as String?
      ..sessionDate = json['session_date'] == null
          ? null
          : DateTime.parse(json['session_date'] as String)
      ..sessionTime = json['session_time'] as String?
      ..sessionDatetime = json['session_datetime'] == null
          ? null
          : DateTime.parse(json['session_datetime'] as String)
      ..duration = json['duration'] as String?
      ..programTitle = json['program_title'] as String?
      ..programId = json['program_id'] as String?
      ..status = json['status'] == null
          ? null
          : GetSessionDetailsStatusModel.fromJson(
              json['status'] as Map<String, dynamic>);

Map<String, dynamic> _$GetSessionDetailsDataModelToJson(
        GetSessionDetailsDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'instructor': instance.instructor,
      'users': instance.users?.map((e) => e.toJson()).toList(),
      'meeting_url': instance.meetingUrl,
      'session_date': instance.sessionDate?.toIso8601String(),
      'session_time': instance.sessionTime,
      'session_datetime': instance.sessionDatetime?.toIso8601String(),
      'duration': instance.duration,
      'program_title': instance.programTitle,
      'program_id': instance.programId,
      'status': instance.status?.toJson(),
    };

GetSessionDetailsUserModel _$GetSessionDetailsUserModelFromJson(
        Map<String, dynamic> json) =>
    GetSessionDetailsUserModel()
      ..id = (json['id'] as num?)?.toInt()
      ..userName = json['user_name'] as String?
      ..userImage = json['user_image'] as String?;

Map<String, dynamic> _$GetSessionDetailsUserModelToJson(
        GetSessionDetailsUserModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'user_name': instance.userName,
      'user_image': instance.userImage,
    };

GetSessionDetailsStatusModel _$GetSessionDetailsStatusModelFromJson(
        Map<String, dynamic> json) =>
    GetSessionDetailsStatusModel()
      ..label = json['label'] as String?
      ..color = json['color'] as String?
      ..key = json['key'] as String?;

Map<String, dynamic> _$GetSessionDetailsStatusModelToJson(
        GetSessionDetailsStatusModel instance) =>
    <String, dynamic>{
      'label': instance.label,
      'color': instance.color,
      'key': instance.key,
    };
