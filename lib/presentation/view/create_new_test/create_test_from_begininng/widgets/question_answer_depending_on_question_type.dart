import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/edit_quiz_qustions/view/edit_question_view.dart';
import 'package:eazifly/presentation/view/question_bank/question_area_itrm.dart';
import 'package:flutter/material.dart';

class QuestionAnswerDependingOnQuestionType extends StatelessWidget {
  final String qtype;
  final TextEditingController essayQuestionAnswerConrtoller;
  const QuestionAnswerDependingOnQuestionType({
    super.key,
    required this.qtype,
    required this.essayQuestionAnswerConrtoller,
  });

  @override
  Widget build(BuildContext context) {
    switch (qtype) {
      case "سؤال مقالي":
        return QuestionAreaItem(
          qText: "الاجابة",
          enabled: true,
          controller: essayQuestionAnswerConrtoller,
        );
      case "صح و خطأ":
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => 8.ph,
          itemBuilder: (context, index) => MultipleChoiceWidget(
            validator: (v) {
              if (v!.isEmpty) {
                return "required";
              }
              return null;
            },
            controller: TextEditingController(),
            symbol: answersSymbols[index],
            isSelected: index == 0,
          ),
          itemCount: 2,
        );
      case "إختيار من متعدد":
        return ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) => 8.ph,
          itemBuilder: (context, index) => MultipleChoiceWidget(
            controller: TextEditingController(),
            symbol: answersSymbols[index],
            isSelected: false,
          ),
          itemCount: 4,
        );
      default:
        return const Text("Error");
    }
  }
}
