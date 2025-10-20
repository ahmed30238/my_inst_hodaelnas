import 'package:eazifly/data/models/home/edit/quizzes/get_quiz_model.dart';
import 'package:eazifly/data/models/quiz/get_quiz_users_answers_model.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/show_users_essay_question_display_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/show_users_multiple_choice_question_widget.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/show_users_true_false_question_widget.dart';
import 'package:flutter/material.dart';

class QuestionBuilder extends StatelessWidget {
  final GetQuizQuestionModel? quizItem;
  final int index;
  final GetQuizUsersAnswersAnswerModel? studentAnswer;

  const QuestionBuilder({
    super.key,
    this.quizItem,
    required this.index,
    this.studentAnswer,
  });

  @override
  Widget build(BuildContext context) {
    if (quizItem == null) {
      return const SizedBox.shrink();
    }
    final questionNumber = index + 1;
    final questionType = quizItem?.type ?? "";
    final questionLevel = quizItem?.level ?? "";
    final questionTitle = quizItem?.title ?? "";

    switch (questionType) {
      case "text":
        return EssayQuestionDisplayWidget(
          level: questionLevel,
          questionNumber: questionNumber,
          type: questionType,
          title: questionTitle,
          studentAnswer: studentAnswer,
        );

      case "multiple_choice":
        return MultipleChoiceQuestionWidget(
          questionNumber: questionNumber,
          type: questionType,
          level: questionLevel,
          title: questionTitle,
          options: quizItem?.options ?? [],
          studentAnswer: studentAnswer,
        );

      default:
        return TrueFalseQuestionWidget(
          index: index,
          level: questionLevel,
          type: questionType,
          title: questionTitle,
          options: quizItem?.options ?? [],
          studentAnswer: studentAnswer,
        );
    }
  }
}
