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
  final String type;
  final String level;
  final int index;
  final List<Widget> choices;
  final bool isEditable;
  const TrueFalseQuestionAreaWidget({
    super.key,
    required this.choices,
    required this.type,
    required this.level,
    required this.controller,
    required this.index,
    this.symbol,
    this.isEditable = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        QuestionTitleItem(
          questionNumber: index + 1,
          text1Btn: type,
          text2Btn: level,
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
        if (isEditable)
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
