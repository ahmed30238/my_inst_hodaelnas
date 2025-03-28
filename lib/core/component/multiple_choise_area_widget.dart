import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/question_bank/question_area_itrm.dart';
import 'package:eazifly/presentation/view/question_bank/question_item.dart';
import 'package:eazifly/presentation/view/question_bank/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MultipleChoiseAreaWidget extends StatelessWidget {
  final TextEditingController controller;
  const MultipleChoiseAreaWidget({
    super.key,
    required this.controller,
    required this.choices,
  });

  final List<Widget> choices;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        QuestionTitleItem(
          text2Btn: "صعب جدا",
          text1Btn: "أختيار من متعدد",
          btnWidth2: 90.w,
          btnWidth1: 117.w,
        ),
         QuestionAreaItem(
          qText: "ما هو أكبر كوكب في المجموعة الشمسية؟",
          controller: controller,
        ),
        16.ph,
        const Align(alignment: Alignment.topRight, child: AnswerTextWidget()),
        ...choices,
        12.ph,
        Align(
          alignment: Alignment.bottomLeft,
          child: Text(
            textAlign: TextAlign.left,
            "يمكن تعديل الاجابة بالضغط عليها",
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
