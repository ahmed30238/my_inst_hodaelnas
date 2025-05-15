import 'dart:convert';

import 'package:eazifly/data/models/quiz/qustion/post_qusetion.dart';

class PostQuizWithNewQuestionTojson {
  final int numberOfQuestions;
  final String title;
  final String deadline;
  final int programId;
  final List<Question> questions;

  PostQuizWithNewQuestionTojson({
    required this.numberOfQuestions,
    required this.title,
    required this.deadline,
    required this.programId,
    required this.questions,
  });

  Map<String, dynamic> toJson() {
    return {
      'number_of_questions': numberOfQuestions,
      'title': title,
      'deadline': deadline,
      'program_id': programId,
      'questions': List<dynamic>.from(questions.map((x) => x.toJson())),
    };
  }

  String toJsonString() => json.encode(toJson());
}



