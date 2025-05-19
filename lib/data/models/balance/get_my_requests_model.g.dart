// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_my_requests_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetMyRequestsModel _$GetMyRequestsModelFromJson(Map<String, dynamic> json) =>
    GetMyRequestsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) =>
              GetMyRequestsDatumModel.fromJson(e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetMyRequestsModelToJson(GetMyRequestsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetMyRequestsDatumModel _$GetMyRequestsDatumModelFromJson(
        Map<String, dynamic> json) =>
    GetMyRequestsDatumModel()
      ..id = (json['id'] as num?)?.toInt()
      ..amount = json['amount'] as String?
      ..instructor = json['instructor'] as String?
      ..instructorPaymentMethod = json['instructor_payment_method_'] as String?
      ..status = json['status'] as String?
      ..note = json['note'] as String?
      ..createdAt = json['created_at'] == null
          ? null
          : DateTime.parse(json['created_at'] as String);

Map<String, dynamic> _$GetMyRequestsDatumModelToJson(
        GetMyRequestsDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amount': instance.amount,
      'instructor': instance.instructor,
      'instructor_payment_method_': instance.instructorPaymentMethod,
      'status': instance.status,
      'note': instance.note,
      'created_at': instance.createdAt?.toIso8601String(),
    };
