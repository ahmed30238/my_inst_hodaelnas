import 'package:eazifly/domain/entities/post_question_entities.dart';
import 'package:json_annotation/json_annotation.dart';
part 'post_qusetion.g.dart';

@JsonSerializable(explicitToJson: true)
class PostQuestionModel extends PostQuestionEntities{
  PostQuestionModel();

  factory PostQuestionModel.fromJson(Map<String, dynamic> json) =>
      _$PostQuestionModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostQuestionModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PostQuestionDataModel extends PostQuestionDataEntities{
  PostQuestionDataModel();

  factory PostQuestionDataModel.fromJson(Map<String, dynamic> json) =>
      _$PostQuestionDataModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostQuestionDataModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class PostQuestionOptionModel extends PostQuestionOPtionEntities{
  PostQuestionOptionModel();

  factory PostQuestionOptionModel.fromJson(Map<String, dynamic> json) =>
      _$PostQuestionOptionModelFromJson(json);

  Map<String, dynamic> toJson() => _$PostQuestionOptionModelToJson(this);
}

class QuestionDataToJson {
  final List<Question> questions;

  QuestionDataToJson({required this.questions});

  Map<String, dynamic> toJson() {
    return {
      'questions': questions.map((question) => question.toJson()).toList(),
    };
  }
}

class Question {
  final String type;
  final String level;
  final int mark;
  final int programId;
  final QuestionContent ar;
  final QuestionContent en;
  final List<QuestionOption> options;

  Question({
    required this.type,
    required this.level,
    required this.mark,
    required this.programId,
    required this.ar,
    required this.en,
    required this.options,
  });

  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'level': level,
      'mark': mark,
      'program_id': programId,
      'ar': ar.toJson(),
      'en': en.toJson(),
      'options': options.map((option) => option.toJson()).toList(),
    };
  }
}

class QuestionContent {
  final String title;

  QuestionContent({required this.title});

  Map<String, dynamic> toJson() {
    return {
      'title': title,
    };
  }
}

class QuestionOption {
  final String optionStatus;
  final QuestionContent ar;
  final QuestionContent en;

  QuestionOption({
    required this.optionStatus,
    required this.ar,
    required this.en,
  });

  Map<String, dynamic> toJson() {
    return {
      'option_status': optionStatus,
      'ar': ar.toJson(),
      'en': en.toJson(),
    };
  }
}
