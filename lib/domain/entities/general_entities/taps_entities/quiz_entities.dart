
import 'package:json_annotation/json_annotation.dart';

import '../../../../data/models/general_models/taps_models/quiz_model.dart';
import '../../base_entity/paginated_response_entity.dart';

class GeneralQuizzesListEntity extends PaginatedResponseEntity {
  @JsonKey(name: "data")
  List<GeneralQuizzesListDatumModel>? data;

  GeneralQuizzesListEntity({
    this.data,
    super.status,
    super.message,
    super.links,
    super.meta,
  });
}

class GeneralQuizzesListDatumEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "level")
  String? level;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "number_of_questions")
  String? numberOfQuestions;
  @JsonKey(name: "created_at")
  DateTime? createdAt;
  @JsonKey(name: "program_id")
  int? programId;
  @JsonKey(name: "instructor_id")
  int? instructorId;
  @JsonKey(name: "questions")
  List<GeneralQuizzesListQuestionModel>? questions;
  @JsonKey(name: "user_answer")
  GeneralQuizzesListUserAnswerModel? userAnswer;
  @JsonKey(name: "deadline")
  DateTime? deadline;

  GeneralQuizzesListDatumEntity({
    this.id,
    this.level,
    this.title,
    this.numberOfQuestions,
    this.createdAt,
    this.programId,
    this.instructorId,
    this.questions,
    this.userAnswer,
    this.deadline,
  });
}

class GeneralQuizzesListQuestionEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "type")
  String? type;
  @JsonKey(name: "level")
  String? level;
  @JsonKey(name: "mark")
  String? mark;
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "options")
  List<GeneralQuizzesListOptionModel>? options;

  GeneralQuizzesListQuestionEntity({
    this.id,
    this.title,
    this.type,
    this.level,
    this.mark,
    this.status,
    this.options,
  });
}

class GeneralQuizzesListOptionEntity {
  @JsonKey(name: "id")
  int? id;
  @JsonKey(name: "title")
  String? title;
  @JsonKey(name: "option_status")
  String? optionStatus;

  GeneralQuizzesListOptionEntity({this.id, this.title, this.optionStatus});
}

class GeneralQuizzesListUserAnswerEntity {
  @JsonKey(name: "status")
  String? status;
  @JsonKey(name: "total_mark")
  String? totalMark;
  @JsonKey(name: "full_mark")
  String? fullMark;
  @JsonKey(name: "question_answer")
  List<dynamic>? questionAnswer;

  GeneralQuizzesListUserAnswerEntity({
    this.status,
    this.totalMark,
    this.fullMark,
    this.questionAnswer,
  });
}