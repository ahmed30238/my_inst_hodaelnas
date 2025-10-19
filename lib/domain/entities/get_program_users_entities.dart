import 'package:eazifly/data/models/general_models/student_model.dart';
import 'package:eazifly/domain/entities/base_entity/paginated_response_entity.dart';
import 'package:json_annotation/json_annotation.dart';

class GetProgramUsersEntities extends PaginatedResponseEntity {
  @JsonKey(name: "data")
  List<GeneralStudentModel>? data;

  GetProgramUsersEntities({
    this.data,
    super.links,
    super.message,
    super.meta,
    super.status,
  });
}

class GetProgramUsersProgramEntities {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "image")
  String? image;

  GetProgramUsersProgramEntities({this.title, this.image});
}


