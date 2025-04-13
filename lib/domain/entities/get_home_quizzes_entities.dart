import 'package:eazifly/data/models/home/edit/quizzes/get_home_quizzes.dart';
import 'package:json_annotation/json_annotation.dart';

class GetHomeQuizzesEntities {
  @JsonKey(name: "data")
  List<GetHomeQuizzesDatumModel>? data;
  @JsonKey(name: "status")
  int? status;
  @JsonKey(name: "message")
  String? message;
  GetHomeQuizzesEntities({
    this.data,
    this.status,
    this.message,
  });
}

class GetHomeQuizzesDatumEntities {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "program_title")
  String? programTitle;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "program_id")
  int? programId;
  @JsonKey(name: "students")
  List<dynamic>? students;
  GetHomeQuizzesDatumEntities({
    this.id,
    this.programTitle,
    this.status,
    this.programId,
    this.students,
  });
}
