import 'package:eazifly/data/models/quiz/qustion/change_question_status_model.dart';
import 'package:json_annotation/json_annotation.dart';

class ChangeQuestionStatusEntities {
  @JsonKey(name: "data")
  ChangeQuestionDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;

  ChangeQuestionStatusEntities({
    this.data,
    this.status,
    this.message,
  });
}

class ChangeQuestionDataEntities {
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
  List<ChangeQuestionStatusOptionModel>? options;
  ChangeQuestionDataEntities({
    this.id,
    this.title,
    this.type,
    this.level,
    this.mark,
    this.status,
    this.options,
  });
}

class ChangeQuestionStatusOptionEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "option_status")
  String? optionStatus;
  ChangeQuestionStatusOptionEntities({
    this.id,
    this.title,
    this.optionStatus,
  });
}
