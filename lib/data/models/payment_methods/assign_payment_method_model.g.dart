// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assign_payment_method_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AssignPaymentMethodModel _$AssignPaymentMethodModelFromJson(
        Map<String, dynamic> json) =>
    AssignPaymentMethodModel()
      ..data = json['data'] == null
          ? null
          : AssignPaymentMethodDataModel.fromJson(
              json['data'] as Map<String, dynamic>)
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$AssignPaymentMethodModelToJson(
        AssignPaymentMethodModel instance) =>
    <String, dynamic>{
      'data': instance.data?.toJson(),
      'status': instance.status,
      'message': instance.message,
    };

AssignPaymentMethodDataModel _$AssignPaymentMethodDataModelFromJson(
        Map<String, dynamic> json) =>
    AssignPaymentMethodDataModel()
      ..id = (json['id'] as num?)?.toInt()
      ..paymentMethodData = json['payment_method_data'] == null
          ? null
          : AssignPaymentMethodPaymentMethodDataModel.fromJson(
              json['payment_method_data'] as Map<String, dynamic>)
      ..accountInformation = json['account_information'] == null
          ? null
          : AssignPaymentMethodAccountInformationModel.fromJson(
              json['account_information'] as Map<String, dynamic>);

Map<String, dynamic> _$AssignPaymentMethodDataModelToJson(
        AssignPaymentMethodDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'payment_method_data': instance.paymentMethodData?.toJson(),
      'account_information': instance.accountInformation?.toJson(),
    };

AssignPaymentMethodAccountInformationModel
    _$AssignPaymentMethodAccountInformationModelFromJson(
            Map<String, dynamic> json) =>
        AssignPaymentMethodAccountInformationModel()
          ..name = json['name'] as String?
          ..password = json['password'] as String?
          ..cardNumber = json['card_number'] as String?;

Map<String, dynamic> _$AssignPaymentMethodAccountInformationModelToJson(
        AssignPaymentMethodAccountInformationModel instance) =>
    <String, dynamic>{
      'name': instance.name,
      'password': instance.password,
      'card_number': instance.cardNumber,
    };

AssignPaymentMethodPaymentMethodDataModel
    _$AssignPaymentMethodPaymentMethodDataModelFromJson(
            Map<String, dynamic> json) =>
        AssignPaymentMethodPaymentMethodDataModel()
          ..id = (json['id'] as num?)?.toInt()
          ..title = json['title'] as String?
          ..paymentMethodsInformation = json['payment_methods_information'] ==
                  null
              ? null
              : AssignPaymentMethodPaymentMethodsInformationModel.fromJson(
                  json['payment_methods_information'] as Map<String, dynamic>);

Map<String, dynamic> _$AssignPaymentMethodPaymentMethodDataModelToJson(
        AssignPaymentMethodPaymentMethodDataModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'payment_methods_information':
          instance.paymentMethodsInformation?.toJson(),
    };

AssignPaymentMethodPaymentMethodsInformationModel
    _$AssignPaymentMethodPaymentMethodsInformationModelFromJson(
            Map<String, dynamic> json) =>
        AssignPaymentMethodPaymentMethodsInformationModel()
          ..columns = (json['columns'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList();

Map<String, dynamic> _$AssignPaymentMethodPaymentMethodsInformationModelToJson(
        AssignPaymentMethodPaymentMethodsInformationModel instance) =>
    <String, dynamic>{
      'columns': instance.columns,
    };
