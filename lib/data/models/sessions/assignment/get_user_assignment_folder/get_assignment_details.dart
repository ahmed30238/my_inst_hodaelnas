import 'package:eazifly/domain/entities/get_assignment_details_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'get_assignment_details.g.dart';

@JsonSerializable(explicitToJson: true)
class GetAssignmentDetailsModel extends GetAssignmentDetailsEntities{

    GetAssignmentDetailsModel();

    factory GetAssignmentDetailsModel.fromJson(Map<String, dynamic> json) => _$GetAssignmentDetailsModelFromJson(json);

    Map<String, dynamic> toJson() => _$GetAssignmentDetailsModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class GetAssignmentDetailsDatumModel extends GetAssignmentDetailsDatumEntities{


    GetAssignmentDetailsDatumModel();

    factory GetAssignmentDetailsDatumModel.fromJson(Map<String, dynamic> json) => _$GetAssignmentDetailsDatumModelFromJson(json);

    Map<String, dynamic> toJson() => _$GetAssignmentDetailsDatumModelToJson(this);
}
