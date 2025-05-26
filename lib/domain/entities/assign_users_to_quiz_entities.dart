import 'package:json_annotation/json_annotation.dart';

class AssignUsersToQuizEntities {
      @JsonKey(name: "data")
    dynamic data;
    @JsonKey(name: "status")
    int? status;
    @JsonKey(name: "message")
    String? message;
    AssignUsersToQuizEntities({this.data, this.status, this.message});
}