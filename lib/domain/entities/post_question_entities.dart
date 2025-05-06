import 'package:json_annotation/json_annotation.dart';

class PostQuestionEntities {
    @JsonKey(name: "data")
    List<int>? data;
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
