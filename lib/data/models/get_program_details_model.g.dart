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
      ..whyUs = json['why_us'] as List<dynamic>?
      ..learningTrack = json['learning_track'] as String?
      ..programType = json['program_type'] as String?
      ..specialFor = json['special_for'] as String?
      ..installment = json['installment'] as String?
      ..category = json['category'] as String?
      ..image = json['image'] as String?
      ..cover = json['cover'] as String?
      ..status = json['status'] == null
          ? null
          : GetProgramDetailsStatusModel.fromJson(
              json['status'] as Map<String, dynamic>)
      ..faqs = json['faqs'] as List<dynamic>?
      ..specialization = json['specialization'] as String?
      ..specializationId = (json['specialization_id'] as num?)?.toInt()
      ..instructors = (json['instructors'] as List<dynamic>?)
          ?.map((e) => GetProgramDetailsInstructorModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..users = (json['users'] as List<dynamic>?)
          ?.map((e) =>
              GetProgramDetailsUserModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..paymentMethods = (json['payment_methods'] as List<dynamic>?)
          ?.map((e) => GetProgramDetailsPaymentMethodModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..programContent = (json['program_content'] as List<dynamic>?)
          ?.map((e) => GetProgramDetailsProgramContentModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..plans = (json['plans'] as List<dynamic>?)
          ?.map((e) =>
              GetProgramDetailsPlanModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..numberOfStudents = (json['number of students'] as num?)?.toInt();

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
      'cover': instance.cover,
      'status': instance.status?.toJson(),
      'faqs': instance.faqs,
      'specialization': instance.specialization,
      'specialization_id': instance.specializationId,
      'instructors': instance.instructors?.map((e) => e.toJson()).toList(),
      'users': instance.users?.map((e) => e.toJson()).toList(),
      'payment_methods':
          instance.paymentMethods?.map((e) => e.toJson()).toList(),
      'program_content':
          instance.programContent?.map((e) => e.toJson()).toList(),
      'plans': instance.plans?.map((e) => e.toJson()).toList(),
      'number of students': instance.numberOfStudents,
    };

GetProgramDetailsInstructorModel _$GetProgramDetailsInstructorModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramDetailsInstructorModel()
      ..id = (json['id'] as num?)?.toInt()
      ..nameEn = json['name_en'] as String?
      ..nameAr = json['name_ar'] as String?
      ..phone = json['phone'] as String?
      ..status = json['status'] == null
          ? null
          : GetProgramDetailsStatusModel.fromJson(
              json['status'] as Map<String, dynamic>)
      ..email = json['email'] as String?
      ..amountPerHour = json['amount_per_hour'] as String?
      ..whatsApp = json['whats_app'] as String?
      ..createdAt = json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String)
      ..address = json['address'] as String?
      ..age = json['age'] as String?
      ..experienceYears = json['experience_years'] as String?
      ..gender = json['gender'] as String?
      ..canApproveQuestion = json['can_approve_question'] as String?
      ..image = json['image'] as String?
      ..specializations = (json['specializations'] as List<dynamic>?)
          ?.map((e) => GetProgramDetailsSpecializationModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..instructorPaymentMethodId =
          (json['instructor_payment_method_id'] as num?)?.toInt()
      ..token = json['token'];

Map<String, dynamic> _$GetProgramDetailsInstructorModelToJson(
        GetProgramDetailsInstructorModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name_en': instance.nameEn,
      'name_ar': instance.nameAr,
      'phone': instance.phone,
      'status': instance.status?.toJson(),
      'email': instance.email,
      'amount_per_hour': instance.amountPerHour,
      'whats_app': instance.whatsApp,
      'created_at': instance.createdAt?.toIso8601String(),
      'address': instance.address,
      'age': instance.age,
      'experience_years': instance.experienceYears,
      'gender': instance.gender,
      'can_approve_question': instance.canApproveQuestion,
      'image': instance.image,
      'specializations':
          instance.specializations?.map((e) => e.toJson()).toList(),
      'instructor_payment_method_id': instance.instructorPaymentMethodId,
      'token': instance.token,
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

GetProgramDetailsStatusModel _$GetProgramDetailsStatusModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramDetailsStatusModel()
      ..label = json['label'] as String?
      ..key = json['key'] as String?
      ..color = json['color'] as String?;

Map<String, dynamic> _$GetProgramDetailsStatusModelToJson(
        GetProgramDetailsStatusModel instance) =>
    <String, dynamic>{
      'label': instance.label,
      'key': instance.key,
      'color': instance.color,
    };

GetProgramDetailsPaymentMethodModel
    _$GetProgramDetailsPaymentMethodModelFromJson(Map<String, dynamic> json) =>
        GetProgramDetailsPaymentMethodModel()
          ..id = (json['id'] as num?)?.toInt()
          ..title = json['title'] as String?
          ..description = json['description'] as String?
          ..image = json['image'] as String?
          ..howToUse = json['how_to_use'] as String?
          ..payOn = json['pay_on'] as String?
          ..programId = json['program_id'] as String?;

Map<String, dynamic> _$GetProgramDetailsPaymentMethodModelToJson(
        GetProgramDetailsPaymentMethodModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'image': instance.image,
      'how_to_use': instance.howToUse,
      'pay_on': instance.payOn,
      'program_id': instance.programId,
    };

GetProgramDetailsPlanModel _$GetProgramDetailsPlanModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramDetailsPlanModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..program = json['program'] as String?
      ..label = json['label'] as String?
      ..description = json['description'] as String?
      ..currency = json['currency'] as String?
      ..price = json['price'] as String?
      ..discountPrice = json['discount_price'] as String?
      ..subscripeDays = json['subscripe_days'] as String?
      ..duration = json['duration'] as String?
      ..numberOfSessionPerWeek = json['number_of_session_per_week'] as String?
      ..isSpecialPlan = json['is_special_plan'] as bool?
      ..type = json['type'] as String?
      ..planTitle = json['plan_title'] as String?
      ..subscriptionPlan = json['subscription_plan'] as String?;

Map<String, dynamic> _$GetProgramDetailsPlanModelToJson(
        GetProgramDetailsPlanModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'program': instance.program,
      'label': instance.label,
      'description': instance.description,
      'currency': instance.currency,
      'price': instance.price,
      'discount_price': instance.discountPrice,
      'subscripe_days': instance.subscripeDays,
      'duration': instance.duration,
      'number_of_session_per_week': instance.numberOfSessionPerWeek,
      'is_special_plan': instance.isSpecialPlan,
      'type': instance.type,
      'plan_title': instance.planTitle,
      'subscription_plan': instance.subscriptionPlan,
    };

GetProgramDetailsProgramContentModel
    _$GetProgramDetailsProgramContentModelFromJson(Map<String, dynamic> json) =>
        GetProgramDetailsProgramContentModel()
          ..id = (json['id'] as num?)?.toInt()
          ..title = json['title'] as String?
          ..description = json['description'] as String?
          ..chapters = (json['chapters'] as List<dynamic>?)
              ?.map((e) => GetProgramDetailsChapterModel.fromJson(
                  e as Map<String, dynamic>))
              .toList();

Map<String, dynamic> _$GetProgramDetailsProgramContentModelToJson(
        GetProgramDetailsProgramContentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'chapters': instance.chapters?.map((e) => e.toJson()).toList(),
    };

GetProgramDetailsChapterModel _$GetProgramDetailsChapterModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramDetailsChapterModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..description = json['description'] as String?
      ..file = json['file']
      ..fileType = json['file_type']
      ..lessons = (json['lessons'] as List<dynamic>?)
          ?.map((e) =>
              GetProgramDetailsLessonModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetProgramDetailsChapterModelToJson(
        GetProgramDetailsChapterModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'file': instance.file,
      'file_type': instance.fileType,
      'lessons': instance.lessons?.map((e) => e.toJson()).toList(),
    };

GetProgramDetailsLessonModel _$GetProgramDetailsLessonModelFromJson(
        Map<String, dynamic> json) =>
    GetProgramDetailsLessonModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..description = json['description'] as String?
      ..isFinished = json['is_finished'] as String?
      ..points = json['points'] as String?
      ..isDone = json['is_done'] as bool?;

Map<String, dynamic> _$GetProgramDetailsLessonModelToJson(
        GetProgramDetailsLessonModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'is_finished': instance.isFinished,
      'points': instance.points,
      'is_done': instance.isDone,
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
