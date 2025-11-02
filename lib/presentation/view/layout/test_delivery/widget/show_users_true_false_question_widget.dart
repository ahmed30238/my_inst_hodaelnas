import 'package:eazifly/core/component/true_false_question_area_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/data/models/home/edit/quizzes/get_quiz_model.dart';
import 'package:eazifly/data/models/quiz/get_quiz_users_answers_model.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/show_users_choice_widgets_builder.dart';
import 'package:flutter/material.dart';

class TrueFalseQuestionWidget extends StatelessWidget {
  final int index;
  final String level;
  final String type;
  final String title;
  final List<GetQuizOptionModel> options;
  final GetQuizUsersAnswersAnswerModel? studentAnswer;

  const TrueFalseQuestionWidget({
    super.key,
    required this.index,
    required this.level,
    required this.type,
    required this.title,
    required this.options,
    this.studentAnswer,
  });

  @override
  Widget build(BuildContext context) {
    final trueFalseOptions = options.take(2).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TrueFalseQuestionAreaWidget(
          isEditable: false,
          index: index,
          level: level,
          type: type,
          controller: TextEditingController(text: title),
          choices: ChoiceWidgetsBuilder.buildChoiceWidgets(
            trueFalseOptions,
            isTrueFalse: true,
            studentAnswer: studentAnswer,
          ),
        ),
        16.ph,
      ],
    );
  }
}
