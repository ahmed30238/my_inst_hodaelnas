import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/edit_quiz_qustions/view/edit_question_view.dart';
import 'package:eazifly/presentation/view/question_bank/question_area_itrm.dart';
import 'package:eazifly/presentation/view/question_bank/question_item.dart';
import 'package:eazifly/presentation/view/question_bank/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChosenQusetionAndAnswerContainer extends StatelessWidget {
  final String qType;
  final String difficultyLevel;
  final TextEditingController controller;

  const ChosenQusetionAndAnswerContainer({
    super.key,
    required this.difficultyLevel,
    required this.controller,
    required this.qType,
    // required this.cubit,
  });

  // final CreateTestFromBeginningCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      child: Form(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            QuestionTitleItem(
              text1Btn: qType,
              text2Btn: difficultyLevel,
              btnWidth1: 60.w,
              btnWidth2: 60.h,
            ),
            QuestionAreaItem(
                enabled: true,
                controller: controller,
                qText:
                    "مثال :هذا النص هو مثال لنص يمكن أن يستبدل  مثال :هذا النص هو مثال لنص يمكن أن يستبدل ؟"),
            20.ph,
            const AnswerTextWidget(),
            8.ph,
            const MultipleChoiceWidget(
              symbol: "h",
              isSelected: false,
            ),
          ],
        ),
      ),
    );
  }
}
