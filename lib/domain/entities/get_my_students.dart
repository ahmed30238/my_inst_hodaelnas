import 'package:eazifly/data/models/general_models/program_model.dart';
import 'package:eazifly/data/models/home/get_my_students_model/get_my_students_model.dart';
import 'package:eazifly/domain/entities/base_entity/paginated_response_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../data/models/general_models/student_model.dart';

class GetMyStudentsEntity extends PaginatedResponseEntity {
  List<DatumModel>? data;

  GetMyStudentsEntity({
    this.data,
    super.status,
    super.message,
    super.links,
    super.meta,
  });
}

class DatumEntity {
  GeneralStudentModel? student;
  GeneralProgramModel? program;

  DatumEntity({this.student, this.program});
}

class InstructurEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "image")
  String? image;

  InstructurEntity({this.id, this.name, this.image});
}

class ProgramElementEntity {
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "image")
  String? image;

  ProgramElementEntity({this.title, this.image});
}
