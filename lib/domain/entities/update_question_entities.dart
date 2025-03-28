import 'package:eazifly/data/models/quiz/qustion/update_question_model.dart';
import 'package:json_annotation/json_annotation.dart';

class UpdateQuestionEntities {
  @JsonKey(name: "data")
  UpdateQuestionDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  UpdateQuestionEntities({
    this.data,
    this.status,
    this.message,
  });
}

class UpdateQuestionDataEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "level")
  String? level;
  @JsonKey(name: "mark")
  int? mark;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "options")
  List<UpdateQuestionOptionModel>? options;
  UpdateQuestionDataEntities({
    this.id,
    this.title,
    this.type,
    this.level,
    this.mark,
    this.status,
    this.options,
  });
}

class UpdateQuestionOptionEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "option_status")
  String? optionStatus;
  UpdateQuestionOptionEntities({
    this.id,
    this.title,
    this.optionStatus,
  });
}
