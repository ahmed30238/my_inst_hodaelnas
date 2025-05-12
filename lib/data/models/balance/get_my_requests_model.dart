import 'package:eazifly/domain/entities/get_my_requests_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_my_requests_model.g.dart';

@JsonSerializable(explicitToJson: true)
class GetMyRequestsModel extends GetMyRequestsEntities{

    GetMyRequestsModel();

    factory GetMyRequestsModel.fromJson(Map<String, dynamic> json) => _$GetMyRequestsModelFromJson(json);

    Map<String, dynamic> toJson() => _$GetMyRequestsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetMyRequestsDatumModel extends GetMyRequestsDatumEntities{


    GetMyRequestsDatumModel();

    factory GetMyRequestsDatumModel.fromJson(Map<String, dynamic> json) => _$GetMyRequestsDatumModelFromJson(json);

    Map<String, dynamic> toJson() => _$GetMyRequestsDatumModelToJson(this);
}
