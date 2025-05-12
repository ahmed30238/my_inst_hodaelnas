// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post_withdraw_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PostWithdrawRequestModel _$PostWithdrawRequestModelFromJson(
        Map<String, dynamic> json) =>
    PostWithdrawRequestModel()
      ..data = json['data'] == null
          ? null
          : PostWithdrawRequestDataModel.fromJson(
              json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$PostWithdrawRequestModelToJson(
        PostWithdrawRequestModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

PostWithdrawRequestDataModel _$PostWithdrawRequestDataModelFromJson(
        Map<String, dynamic> json) =>
    PostWithdrawRequestDataModel()
      ..id = (json['id'] as num?)?.toInt()
      ..amount = (json['amount'] as num?)?.toInt()
      ..instructor = json['instructor'] as String?
      ..instructorPaymentMethod = json['instructor_payment_method_'] as String?
      ..status = json['status'] as String?
      ..note = json['note'] as String?;

Map<String, dynamic> _$PostWithdrawRequestDataModelToJson(
        PostWithdrawRequestDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'amount': instance.amount,
      'instructor': instance.instructor,
      'instructor_payment_method_': instance.instructorPaymentMethod,
      'status': instance.status,
      'note': instance.note,
    };
