import 'package:eazifly/data/models/home/edit/quizzes/get_quiz_model.dart';
import 'package:eazifly/data/models/quiz/get_quiz_users_answers_model.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/show_users_quiz_question_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuizQuestionsList extends StatelessWidget {
  final List<GetQuizQuestionModel> questions;
  final List<GetQuizUsersAnswersAnswerModel>? studentAnswers;

  const QuizQuestionsList({
    super.key,
    required this.questions,
    this.studentAnswers,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: questions.length,
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      itemBuilder: (context, questionIndex) {
        final quizItem = questions[questionIndex];
        // البحث عن إجابة الطالب لهذا السؤال
        final studentAnswer = studentAnswers?.firstWhere(
          (answer) => answer.questionId == quizItem.id.toString(),
          orElse: () => GetQuizUsersAnswersAnswerModel(),
        );
        
        return QuestionBuilder.buildQuestionWidget(
          quizItem, 
          questionIndex, 
          studentAnswer,
        );
      },
    );
  }
}