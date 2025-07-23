// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_home_quizzes.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetHomeQuizzesModel _$GetHomeQuizzesModelFromJson(Map<String, dynamic> json) =>
    GetHomeQuizzesModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) =>
              GetHomeQuizzesDatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?
      ..meta = json['meta'] == null
          ? null
          : GetHomeQuizzesMetaModel.fromJson(
              json['meta'] as Map<String, dynamic>)
      ..links = json['links'] == null
          ? null
          : GetHomeQuizzesLinksModel.fromJson(
              json['links'] as Map<String, dynamic>);

Map<String, dynamic> _$GetHomeQuizzesModelToJson(
        GetHomeQuizzesModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
      'meta': instance.meta?.toJson(),
      'links': instance.links?.toJson(),
    };

GetHomeQuizzesDatumModel _$GetHomeQuizzesDatumModelFromJson(
        Map<String, dynamic> json) =>
    GetHomeQuizzesDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..programTitle = json['program_title'] as String?
      ..status = json['status'] as String?
      ..programId = (json['program_id'] as num?)?.toInt()
      ..students = (json['students'] as List<dynamic>?)
          ?.map((e) =>
              HomeGetQuizzesStudentModel.fromJson(e as Map<String, dynamic>))
          .toList();

Map<String, dynamic> _$GetHomeQuizzesDatumModelToJson(
        GetHomeQuizzesDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'program_title': instance.programTitle,
      'status': instance.status,
      'program_id': instance.programId,
      'students': instance.students?.map((e) => e.toJson()).toList(),
    };

HomeGetQuizzesStudentModel _$HomeGetQuizzesStudentModelFromJson(
        Map<String, dynamic> json) =>
    HomeGetQuizzesStudentModel()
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
      ..createdAt = json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String)
      ..quizStatus = json['quiz_status'] as String?;

Map<String, dynamic> _$HomeGetQuizzesStudentModelToJson(
        HomeGetQuizzesStudentModel instance) =>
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
      'created_at': instance.createdAt?.toIso8601String(),
      'quiz_status': instance.quizStatus,
    };

GetHomeQuizzesLinksModel _$GetHomeQuizzesLinksModelFromJson(
        Map<String, dynamic> json) =>
    GetHomeQuizzesLinksModel();

Map<String, dynamic> _$GetHomeQuizzesLinksModelToJson(
        GetHomeQuizzesLinksModel instance) =>
    <String, dynamic>{};

GetHomeQuizzesMetaModel _$GetHomeQuizzesMetaModelFromJson(
        Map<String, dynamic> json) =>
    GetHomeQuizzesMetaModel()
      ..currentPage = (json['current_page'] as num?)?.toInt()
      ..lastPage = (json['last_page'] as num?)?.toInt()
      ..perPage = (json['per_page'] as num?)?.toInt()
      ..total = (json['total'] as num?)?.toInt();

Map<String, dynamic> _$GetHomeQuizzesMetaModelToJson(
        GetHomeQuizzesMetaModel instance) =>
    <String, dynamic>{
      'current_page': instance.currentPage,
      'last_page': instance.lastPage,
      'per_page': instance.perPage,
      'total': instance.total,
    };
