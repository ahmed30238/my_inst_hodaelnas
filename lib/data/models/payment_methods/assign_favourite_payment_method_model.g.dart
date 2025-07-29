// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assign_favourite_payment_method_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssignFavouritePaymentMethodModel _$AssignFavouritePaymentMethodModelFromJson(
        Map<String, dynamic> json) =>
    AssignFavouritePaymentMethodModel()
      ..data = json['data']
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$AssignFavouritePaymentMethodModelToJson(
        AssignFavouritePaymentMethodModel instance) =>
    <String, dynamic>{
      'data': instance.data,
      'status': instance.status,
      'message': instance.message,
    };
