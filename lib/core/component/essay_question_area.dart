import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/question_bank/question_area_itrm.dart';
import 'package:eazifly/presentation/view/question_bank/question_item.dart';
import 'package:eazifly/presentation/view/question_bank/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EssayQuestionWidget extends StatelessWidget {
  final String type;
  final String level;
  final int questionNumber;
  final TextEditingController controller;
  const EssayQuestionWidget({
    super.key,
    required this.controller,
    required this.level,
    required this.type,
    required this.questionNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        QuestionTitleItem(
          questionNumber: questionNumber,
          btnWidth1: 65.w,
          btnWidth2: 75.w,
          text1Btn: type,
          text2Btn: level,
        ),
        QuestionAreaItem(
          qText: "ما هي أهم العوامل المؤثرة في التغير المناخي ؟",
          controller: controller,
        ),
        16.ph,
        const AnswerTextWidget(),
        QuestionAreaItem(
          controller: controller,
          qText:
              "لتغير المناخي هو ظاهرة معقدة تتأثر بعدة عوامل رئيسية، تشمل  انبعاثات الغازات الدفيئة ....",
        ),
      ],
    );
  }
}
