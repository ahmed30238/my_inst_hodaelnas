import 'package:eazifly/domain/entities/post_quiz_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'post_quiz_model.g.dart';

@JsonSerializable(explicitToJson: true)
class PostQuizModel extends PostQuizEntities {
  PostQuizModel();

  factory PostQuizModel.fromJson(Map<String, dynamic> json) =>
      _$PostQuizModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostQuizModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PostQuizDataModel extends PostQuizDataEntities {
  PostQuizDataModel();

  factory PostQuizDataModel.fromJson(Map<String, dynamic> json) =>
      _$PostQuizDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostQuizDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PostQuizQuestionModel extends PostQuizQuestionEntities {
  PostQuizQuestionModel();

  factory PostQuizQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$PostQuizQuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostQuizQuestionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PostQuizOptionModel extends PostQuizOptionEntities {
  PostQuizOptionModel();

  factory PostQuizOptionModel.fromJson(Map<String, dynamic> json) =>
      _$PostQuizOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostQuizOptionModelToJson(this);
}

class PostQuizDataToJson {
  final int programId;
  final String level;
  final String title;
  final String deadline;
  final List<int>? questions;
  final int numberOfQuestions;

  PostQuizDataToJson({
    required this.programId,
    required this.level,
    required this.deadline,
    this.questions,
    required this.numberOfQuestions,
    required this.title,
  });

   Map<String, dynamic> toJson() {
    return {
      "deadline": deadline,
      "title" : title,
      'program_id': programId,
      'level': level,
      'number_of_questions': numberOfQuestions,
      if (questions != null) 'questions': questions,
    };
  }
}
