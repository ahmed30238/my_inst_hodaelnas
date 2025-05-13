// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_programs_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetProgramsModel _$GetProgramsModelFromJson(Map<String, dynamic> json) =>
    GetProgramsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => GetProgramDatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetProgramsModelToJson(GetProgramsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetProgramDatumModel _$GetProgramDatumModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramDatumModel()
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
          ?.map((e) => ProgramSessionModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..programType = json['program_type'] as String?
      ..specialFor = json['special_for'] as String?;

Map<String, dynamic> _$GetProgramDatumModelToJson(
        GetProgramDatumModel instance) =>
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

ProgramSessionModel _$ProgramSessionModelFromJson(Map<String, dynamic> json) =>
    ProgramSessionModel()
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
          ?.map((e) =>
              ProgramSessionAssignmentModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$ProgramSessionModelToJson(
        ProgramSessionModel instance) =>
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

ProgramSessionAssignmentModel _$ProgramSessionAssignmentModelFromJson(
        Map<String, dynamic> json) =>
    ProgramSessionAssignmentModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..text = json['text'] as String?
      ..deadline = json['deadline'] == null
          ? null
          : DateTime.parse(json['deadline'] as String)
      ..studenAssignment = (json['studen_assignment'] as List<dynamic>?)
          ?.map((e) =>
              ProgramStudenAssignmentModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$ProgramSessionAssignmentModelToJson(
        ProgramSessionAssignmentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'text': instance.text,
      'deadline': instance.deadline?.toIso8601String(),
      'studen_assignment':
          instance.studenAssignment?.map((e) => e.toJson()).toList(),
    };

ProgramStudenAssignmentModel _$ProgramStudenAssignmentModelFromJson(
        Map<String, dynamic> json) =>
    ProgramStudenAssignmentModel()
      ..id = (json['id'] as num?)?.toInt()
      ..status = json['status'] as String?
      ..mark = json['mark'] as String?
      ..userId = json['user_id'] as String?
      ..fileType = json['file_type'] as String?
      ..file = json['file'] as String?
      ..voiceNote = json['voice_note'] as String?
      ..instructorNote = json['instructor_note']
      ..instructorVoiceNote = json['instructor_voice_note'];

Map<String, dynamic> _$ProgramStudenAssignmentModelToJson(
        ProgramStudenAssignmentModel instance) =>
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
