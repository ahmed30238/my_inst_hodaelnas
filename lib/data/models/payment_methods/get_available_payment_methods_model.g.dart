// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_available_payment_methods_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetInstructorPaymentMethodModel _$GetInstructorPaymentMethodModelFromJson(
        Map<String, dynamic> json) =>
    GetInstructorPaymentMethodModel()
      ..data = (json['data'] as List<dynamic>?)
          ?.map((e) => GetInstructorPaymentMethodDatumModel.fromJson(
              e as Map<String, dynamic>))
          .toList()
      ..status = (json['status'] as num?)?.toInt()
      ..message = json['message'] as String?;

Map<String, dynamic> _$GetInstructorPaymentMethodModelToJson(
        GetInstructorPaymentMethodModel instance) =>
    <String, dynamic>{
      'data': instance.data?.map((e) => e.toJson()).toList(),
      'status': instance.status,
      'message': instance.message,
    };

GetInstructorPaymentMethodDatumModel
    _$GetInstructorPaymentMethodDatumModelFromJson(Map<String, dynamic> json) =>
        GetInstructorPaymentMethodDatumModel()
          ..id = (json['id'] as num?)?.toInt()
          ..title = json['title'] as String?
          ..paymentMethodsInformation = json['payment_methods_information'] ==
                  null
              ? null
              : PaymentMethodsInformationModel.fromJson(
                  json['payment_methods_information'] as Map<String, dynamic>);

Map<String, dynamic> _$GetInstructorPaymentMethodDatumModelToJson(
        GetInstructorPaymentMethodDatumModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'payment_methods_information':
          instance.paymentMethodsInformation?.toJson(),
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
