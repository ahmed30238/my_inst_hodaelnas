import 'package:eazifly/core/component/multiple_choise_area_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/data/models/home/edit/quizzes/get_quiz_model.dart';
import 'package:eazifly/data/models/quiz/get_quiz_users_answers_model.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/show_users_choice_widgets_builder.dart';
import 'package:flutter/material.dart';

class MultipleChoiceQuestionWidget extends StatelessWidget {
  final int questionNumber;
  final String type;
  final String level;
  final String title;
  final List<GetQuizOptionModel> options;
  final GetQuizUsersAnswersAnswerModel? studentAnswer;

  const MultipleChoiceQuestionWidget({
    super.key,
    required this.questionNumber,
    required this.type,
    required this.level,
    required this.title,
    required this.options,
    this.studentAnswer,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        MultipleChoiseAreaWidget(
          isEditable: false,
          questionNumber: questionNumber,
          enabled: false,
          type: type,
          level: level,
          controller: TextEditingController(text: title),
          choices: ChoiceWidgetsBuilder.buildChoiceWidgets(
            options, 
            studentAnswer: studentAnswer,
          ),
        ),
        16.ph,
      ],
    );
  }
}