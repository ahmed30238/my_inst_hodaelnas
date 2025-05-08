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
      ..duration = (json['duration'] as num?)?.toInt()
      ..renew = json['renew'] as String?
      ..sessionType = json['session_type'] as String?
      ..relationType = json['relation_type'] as String?
      ..slug = json['slug'] as String?
      ..goals = json['goals'] as String?
      ..content = json['content'] as String?
      ..limitUsers = json['limit_users'] as String?
      ..whyUs = json['why_us'] as List<dynamic>?
      ..learningTrack = json['learning_track'] as String?
      ..programType = json['program_type'] as String?
      ..specialFor = json['special_for'] as String?
      ..installment = json['installment'] as String?
      ..category = json['category'] as String?
      ..image = json['image']
      ..faqs = json['faqs'] as List<dynamic>?
      ..specialization = json['specialization'] as String?
      ..instructors = (json['instructors'] as List<dynamic>?)
          ?.map((e) => GetProgramDetailsInstructorModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..users = json['users'] as List<dynamic>?
      ..sessions = json['sessions'] as List<dynamic>?
      ..quizzes = (json['quizzes'] as List<dynamic>?)
          ?.map((e) =>
              GetProgramDetailsQuizModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..nextSession = json['next_session']
      ..paymentMethods = (json['payment_methods'] as List<dynamic>?)
          ?.map((e) => GetProgramDetailsPaymentMethodModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..programContent = json['program_content'] as List<dynamic>?;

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
      'faqs': instance.faqs,
      'specialization': instance.specialization,
      'instructors': instance.instructors?.map((e) => e.toJson()).toList(),
      'users': instance.users,
      'sessions': instance.sessions,
      'quizzes': instance.quizzes?.map((e) => e.toJson()).toList(),
      'next_session': instance.nextSession,
      'payment_methods':
          instance.paymentMethods?.map((e) => e.toJson()).toList(),
      'program_content': instance.programContent,
    };

GetProgramDetailsInstructorModel _$GetProgramDetailsInstructorModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramDetailsInstructorModel()
      ..id = (json['id'] as num?)?.toInt()
      ..nameEn = json['name_en'] as String?
      ..nameAr = json['name_ar'] as String?
      ..phone = json['phone'] as String?
      ..whatsApp = json['whats_app'] as String?
      ..address = json['address'] as String?
      ..age = (json['age'] as num?)?.toInt()
      ..gender = json['gender'] as String?
      ..canApproveQuestion = json['can_approve_question'] as String?
      ..image = json['image'] as String?
      ..availabilityTime = (json['AvailabilityTime'] as List<dynamic>?)
          ?.map((e) => GetProgramDetailsAvailabilityTimeModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..specializations = (json['specializations'] as List<dynamic>?)
          ?.map((e) => GetProgramDetailsSpecializationModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..token = json['token'];

Map<String, dynamic> _$GetProgramDetailsInstructorModelToJson(
        GetProgramDetailsInstructorModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_en': instance.nameEn,
      'name_ar': instance.nameAr,
      'phone': instance.phone,
      'whats_app': instance.whatsApp,
      'address': instance.address,
      'age': instance.age,
      'gender': instance.gender,
      'can_approve_question': instance.canApproveQuestion,
      'image': instance.image,
      'AvailabilityTime':
          instance.availabilityTime?.map((e) => e.toJson()).toList(),
      'specializations':
          instance.specializations?.map((e) => e.toJson()).toList(),
      'token': instance.token,
    };

GetProgramDetailsAvailabilityTimeModel
    _$GetProgramDetailsAvailabilityTimeModelFromJson(
            Map<String, dynamic> json) =>
        GetProgramDetailsAvailabilityTimeModel()
          ..id = (json['id'] as num?)?.toInt()
          ..day = json['day'] as String?
          ..startTime = json['start_time'] as String?
          ..endTime = json['end_time'] as String?;

Map<String, dynamic> _$GetProgramDetailsAvailabilityTimeModelToJson(
        GetProgramDetailsAvailabilityTimeModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'day': instance.day,
      'start_time': instance.startTime,
      'end_time': instance.endTime,
    };

GetProgramDetailsSpecializationModel
    _$GetProgramDetailsSpecializationModelFromJson(Map<String, dynamic> json) =>
        GetProgramDetailsSpecializationModel()
          ..id = (json['id'] as num?)?.toInt()
          ..title = json['title'] as String?;

Map<String, dynamic> _$GetProgramDetailsSpecializationModelToJson(
        GetProgramDetailsSpecializationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
    };

GetProgramDetailsPaymentMethodModel
    _$GetProgramDetailsPaymentMethodModelFromJson(Map<String, dynamic> json) =>
        GetProgramDetailsPaymentMethodModel()
          ..id = (json['id'] as num?)?.toInt()
          ..title = json['title'] as String?
          ..description = json['description'] as String?
          ..image = json['image']
          ..payOn = json['pay_on'] as String?;

Map<String, dynamic> _$GetProgramDetailsPaymentMethodModelToJson(
        GetProgramDetailsPaymentMethodModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'image': instance.image,
      'pay_on': instance.payOn,
    };

GetProgramDetailsQuizModel _$GetProgramDetailsQuizModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramDetailsQuizModel()
      ..id = (json['id'] as num?)?.toInt()
      ..level = json['level'] as String?
      ..numberOfQuestions = json['number_of_questions'] as String?
      ..programId = (json['program_id'] as num?)?.toInt()
      ..instructorId = (json['instructor_id'] as num?)?.toInt()
      ..questions = json['questions'] as List<dynamic>?
      ..deadline = json['deadline'];

Map<String, dynamic> _$GetProgramDetailsQuizModelToJson(
        GetProgramDetailsQuizModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'level': instance.level,
      'number_of_questions': instance.numberOfQuestions,
      'program_id': instance.programId,
      'instructor_id': instance.instructorId,
      'questions': instance.questions,
      'deadline': instance.deadline,
    };
