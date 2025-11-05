import 'package:json_annotation/json_annotation.dart';
import 'package:eazifly/domain/entities/delete_assigned_payment_method_entity.dart';

part 'delete_assigned_payment_method_model.g.dart';

@JsonSerializable(explicitToJson: true)
class DeleteAssignedPaymentMethodModel
    extends DeleteAssignedPaymentMethodEntity {
  DeleteAssignedPaymentMethodModel();

  factory DeleteAssignedPaymentMethodModel.fromJson(
    Map<String, dynamic> json,
  ) => _$DeleteAssignedPaymentMethodModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$DeleteAssignedPaymentMethodModelToJson(this);
}
