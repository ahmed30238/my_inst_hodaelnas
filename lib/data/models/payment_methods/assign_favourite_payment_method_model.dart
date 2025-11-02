import 'package:json_annotation/json_annotation.dart';
import 'package:eazifly/domain/entities/assign_favourite_payment_method_entity.dart';

part 'assign_favourite_payment_method_model.g.dart';

@JsonSerializable(explicitToJson: true)
class AssignFavouritePaymentMethodModel
    extends AssignFavouritePaymentMethodEntity {
  AssignFavouritePaymentMethodModel();

  factory AssignFavouritePaymentMethodModel.fromJson(
    Map<String, dynamic> json,
  ) => _$AssignFavouritePaymentMethodModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$AssignFavouritePaymentMethodModelToJson(this);
}
