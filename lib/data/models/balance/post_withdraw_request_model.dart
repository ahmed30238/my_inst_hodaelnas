import 'package:eazifly/domain/entities/post_withdraw_request_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'post_withdraw_request_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PostWithdrawRequestModel extends PostWithdrawRequestEntities {
  PostWithdrawRequestModel();

  factory PostWithdrawRequestModel.fromJson(Map<String, dynamic> json) =>
      _$PostWithdrawRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostWithdrawRequestModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PostWithdrawRequestDataModel extends PostWithdrawRequestDataEntities {
  PostWithdrawRequestDataModel();

  factory PostWithdrawRequestDataModel.fromJson(Map<String, dynamic> json) =>
      _$PostWithdrawRequestDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostWithdrawRequestDataModelToJson(this);
}
