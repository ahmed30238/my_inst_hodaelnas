// import 'package:eazifly/data/models/home/edit/program_tabs/get_program_quizzes_model.dart';
// import 'package:json_annotation/json_annotation.dart';
//
// class GetProgramQuizzesUsingProgramIdEntities {
//   @JsonKey(name: "data")
//   List<GetProgramQuizzesUsingProgramIdModelDatum>? data;
//   @JsonKey(name: "status")
//   int? status;
//   @JsonKey(name: "message")
//   String? message;
//   GetProgramQuizzesUsingProgramIdEntities({
//     this.data,
//     this.status,
//     this.message,
//   });
// }
//
// class GetProgramQuizzesUsingProgramIdDatumEntities {
//   @JsonKey(name: "id")
//   int? id;
//   @JsonKey(name: "level")
//   String? level;
//   @JsonKey(name: "title")
//   String? title;
//   @JsonKey(name: "number_of_questions")
//   String? numberOfQuestions;
//   @JsonKey(name: "program_id")
//   int? programId;
//   @JsonKey(name: "instructor_id")
//   int? instructorId;
//   @JsonKey(name: "questions")
//   List<GetProgramQuizzesUsingProgramIdQuestionModel>? questions;
//   @JsonKey(name: "deadline")
//   DateTime? deadline;
//   GetProgramQuizzesUsingProgramIdDatumEntities({
//     this.id,
//     this.level,
//     this.numberOfQuestions,
//     this.programId,
//     this.instructorId,
//     this.questions,
//     this.deadline,
//   });
// }
//
// class GetProgramQuizzesUsingProgramIdQuestionEntities {
//   @JsonKey(name: "id")
//   int? id;
//   @JsonKey(name: "title")
//   String? title;
//   @JsonKey(name: "type")
//   String? type;
//   @JsonKey(name: "level")
//   String? level;
//   @JsonKey(name: "mark")
//   String? mark;
//   @JsonKey(name: "status")
//   String? status;
//   @JsonKey(name: "options")
//   List<GetProgramQuizzesUsingProgramIdOptionModel>? options;
//   GetProgramQuizzesUsingProgramIdQuestionEntities({
//     this.id,
//     this.title,
//     this.type,
//     this.level,
//     this.mark,
//     this.status,
//     this.options,
//   });
// }
//
// class GetProgramQuizzesUsingProgramIdOptionEntities {
//   @JsonKey(name: "id")
//   int? id;
//   @JsonKey(name: "title")
//   String? title;
//   @JsonKey(name: "option_status")
//   String? optionStatus;
//   GetProgramQuizzesUsingProgramIdOptionEntities({
//     this.id,
//     this.title,
//     this.optionStatus,
//   });
// }
