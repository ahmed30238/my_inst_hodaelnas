import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/question_bank/question_area_itrm.dart';
import 'package:eazifly/presentation/view/question_bank/question_item.dart';
import 'package:eazifly/presentation/view/question_bank/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class EssayQuestionWidget extends StatelessWidget {
  const EssayQuestionWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        QuestionTitleItem(
          btnWidth1: 65.w,
          btnWidth2: 75.w,
          text1Btn: "مقالي",
          text2Btn: "متوسط",
        ),
        const QuestionAreaItem(
          qText: "ما هي أهم العوامل المؤثرة في التغير المناخي ؟",
        ),
        16.ph,
        const AnswerTextWidget(),
        const QuestionAreaItem(
          qText:
              "لتغير المناخي هو ظاهرة معقدة تتأثر بعدة عوامل رئيسية، تشمل  انبعاثات الغازات الدفيئة ....",
        ),
      ],
    );
  }
}