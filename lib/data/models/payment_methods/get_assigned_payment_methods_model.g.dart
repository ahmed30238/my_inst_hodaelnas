// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_assigned_payment_methods_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetAssignedPaymentMethodsModel _$GetAssignedPaymentMethodsModelFromJson(
        Map<String, dynamic> json) =>
    GetAssignedPaymentMethodsModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => GetAssignedPaymentMethodsDatumModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetAssignedPaymentMethodsModelToJson(
        GetAssignedPaymentMethodsModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetAssignedPaymentMethodsDatumModel
    _$GetAssignedPaymentMethodsDatumModelFromJson(Map<String, dynamic> json) =>
        GetAssignedPaymentMethodsDatumModel()
          ..id = (json['id'] as num?)?.toInt()
          ..paymentMethodData = json['payment_method_data'] == null
              ? null
              : PaymentMethodDataModel.fromJson(
                  json['payment_method_data'] as Map<String, dynamic>)
          ..accountInformation = json['account_information'] == null
              ? null
              : AccountInformationModel.fromJson(
                  json['account_information'] as Map<String, dynamic>)
          ..isFavourite = json['is_favourite'] as bool?;

Map<String, dynamic> _$GetAssignedPaymentMethodsDatumModelToJson(
        GetAssignedPaymentMethodsDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'payment_method_data': instance.paymentMethodData?.toJson(),
      'account_information': instance.accountInformation?.toJson(),
      'is_favourite': instance.isFavourite,
    };

PaymentMethodDataModel _$PaymentMethodDataModelFromJson(
        Map<String, dynamic> json) =>
    PaymentMethodDataModel()
      ..id = (json['id'] as num?)?.toInt()
      ..title = json['title'] as String?
      ..paymentMethodsInformation = json['payment_methods_information'] == null
          ? null
          : PaymentMethodsInformationModel.fromJson(
              json['payment_methods_information'] as Map<String, dynamic>);

Map<String, dynamic> _$PaymentMethodDataModelToJson(
        PaymentMethodDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'payment_methods_information':
          instance.paymentMethodsInformation?.toJson(),
    };

AccountInformationModel _$AccountInformationModelFromJson(
        Map<String, dynamic> json) =>
    AccountInformationModel()
      ..name = json['name'] as String?
      ..password = json['password'] as String?
      ..cardNumber = json['card_number'] as String?;

Map<String, dynamic> _$AccountInformationModelToJson(
        AccountInformationModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'password': instance.password,
      'card_number': instance.cardNumber,
    };

PaymentMethodsInformationModel _$PaymentMethodsInformationModelFromJson(
        Map<String, dynamic> json) =>
    PaymentMethodsInformationModel()
      ..columns =
          (json['columns'] as List<dynamic>?)?.map((e) => e as String).toList();

Map<String, dynamic> _$PaymentMethodsInformationModelToJson(
        PaymentMethodsInformationModel instance) =>
    <String, dynamic>{
      'columns': instance.columns,
    };
