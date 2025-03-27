import 'package:eazifly/data/models/quiz/qustion/post_qusetion.dart';
import 'package:json_annotation/json_annotation.dart';

class PostQuestionEntities {
  @JsonKey(name: "data")
  PostQuestionDataModel? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  PostQuestionEntities({
    this.data,
    this.status,
    this.message,
  });
}

class PostQuestionDataEntities {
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
  List<PostQuestionOptionModel>? options;
  PostQuestionDataEntities({
    this.id,
    this.title,
    this.type,
    this.level,
    this.mark,
    this.status,
    this.options,
  });
}

class PostQuestionOPtionEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "option_status")
  String? optionStatus;
  PostQuestionOPtionEntities({
    this.id,
    this.title,
    this.optionStatus,
  });
}
