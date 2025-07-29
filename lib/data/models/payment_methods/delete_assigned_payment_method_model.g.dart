// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_assigned_payment_method_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeleteAssignedPaymentMethodModel _$DeleteAssignedPaymentMethodModelFromJson(
        Map<String, dynamic> json) =>
    DeleteAssignedPaymentMethodModel()
      ..data = json['data']
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$DeleteAssignedPaymentMethodModelToJson(
        DeleteAssignedPaymentMethodModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'status': instance.status,
      'message': instance.message,
    };
