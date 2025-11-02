import 'package:eazifly/domain/entities/base_entity/base_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../data/models/general_models/program_model.dart';

class GetProgramsEntity extends BaseResponseEntity {
  @JsonKey(name: "data")
  List<GeneralProgramModel>? data;

  GetProgramsEntity({this.data, super.status, super.message});
}

class GetProgramsHostEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "icon")
  dynamic icon;
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "link")
  dynamic link;

  GetProgramsHostEntity({this.id, this.title, this.icon, this.type, this.link});
}

class GetProgramsInstructurEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "name")
  String? name;
  @JsonKey(name: "image")
  String? image;

  GetProgramsInstructurEntity({this.id, this.name, this.image});
}
