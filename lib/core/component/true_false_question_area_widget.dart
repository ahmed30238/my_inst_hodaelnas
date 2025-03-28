import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/question_bank/question_area_itrm.dart';
import 'package:eazifly/presentation/view/question_bank/question_item.dart';
import 'package:eazifly/presentation/view/question_bank/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TrueFalseQuestionAreaWidget extends StatelessWidget {
  final String? symbol;
  final TextEditingController controller;

  final List<Widget> choices;
  const TrueFalseQuestionAreaWidget({
    super.key,
    required this.choices,
    required this.controller,
    this.symbol,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        QuestionTitleItem(
          text1Btn: "صح وخطأ",
          text2Btn: "صعب ",
          btnWidth1: 88.w,
          btnWidth2: 69.w,
        ),
        8.ph,
        QuestionAreaItem(
          qText: "الماء يتجمد عند درجة صفر مئوية",
          controller: controller,
        ),
        16.ph,
        const Align(alignment: Alignment.topRight, child: AnswerTextWidget()),
        8.ph,
        ...choices,
        16.ph,
        Align(
          alignment: Alignment.bottomLeft,
          child: Text(
            textAlign: TextAlign.left,
            "حدد الاجابة الصحيحة بالضغط عليها ",
            style: MainTextStyle.mediumTextStyle(
              color: MainColors.blueTextColor,
              fontSize: 11,
            ),
          ),
        ),
      ],
    );
  }
}
