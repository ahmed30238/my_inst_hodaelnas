import 'package:eazifly/domain/entities/get_instructor_payment_method_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_instructor_payment_method_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetInstructorPaymentMethodModel
    extends GetInstructorPaymentMethodEntities {
  GetInstructorPaymentMethodModel();

  factory GetInstructorPaymentMethodModel.fromJson(Map<String, dynamic> json) =>
      _$GetInstructorPaymentMethodModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetInstructorPaymentMethodModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetInstructorPaymentMethodDatumModel
    extends GetInstructorPaymentMethodDatumEntities {
  GetInstructorPaymentMethodDatumModel();

  factory GetInstructorPaymentMethodDatumModel.fromJson(
          Map<String, dynamic> json) =>
      _$GetInstructorPaymentMethodDatumModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$GetInstructorPaymentMethodDatumModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PaymentMethodsInformationModel extends PaymentMethodsInformationEntities {
  PaymentMethodsInformationModel();

  factory PaymentMethodsInformationModel.fromJson(Map<String, dynamic> json) =>
      _$PaymentMethodsInformationModelFromJson(json);

  Map<String, dynamic> toJson() => _$PaymentMethodsInformationModelToJson(this);
}
