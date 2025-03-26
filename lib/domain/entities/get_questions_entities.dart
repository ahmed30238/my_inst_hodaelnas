import 'package:eazifly/data/models/quiz/qustion/get_questions.dart';
import 'package:json_annotation/json_annotation.dart';

class GetQuestionsEntities {
  @JsonKey(name: "data")
  GetQuestionsDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  GetQuestionsEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetQuestionsDataEntities {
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
  List<QuestionOptionModel>? options;
  GetQuestionsDataEntities({
    this.id,
    this.title,
    this.type,
    this.level,
    this.mark,
    this.status,
    this.options,
  });
}

class QuestionOptionEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "option_status")
  String? optionStatus;

  QuestionOptionEntities({
    this.id,
    this.title,
    this.optionStatus,
  });
}
