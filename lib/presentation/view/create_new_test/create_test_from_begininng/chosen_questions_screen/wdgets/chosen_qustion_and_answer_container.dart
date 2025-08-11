import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/widgets/question_answer_depending_on_question_type.dart';
import 'package:eazifly/presentation/view/question_bank/question_area_itrm.dart';
import 'package:eazifly/presentation/view/question_bank/question_item.dart';
import 'package:eazifly/presentation/view/question_bank/text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChosenQusetionAndAnswerContainer extends StatelessWidget {
  final String qType;
  final int trueFalseQIndex;
  final String difficultyLevel;
  final int questionNumber;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final TextEditingController essayQuestionController;
  final bool isDeletable;
  final VoidCallback? onDeleteTap;
  // final TextEditingController multipleChoicesControllers;
  final VoidCallback onMultipleChoiceTap;

  const ChosenQusetionAndAnswerContainer({
    super.key,
    required this.difficultyLevel,
    required this.controller,
    required this.trueFalseQIndex,
    required this.questionNumber,
    required this.essayQuestionController,
    // required this.multipleChoicesControllers,

    this.validator,
    required this.onMultipleChoiceTap,
    required this.qType,
    this.isDeletable = false,
    this.onDeleteTap,
  });
  /*
 
   */

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        QuestionTitleItem(
          text1Btn: qType,
          questionNumber: questionNumber,
          text2Btn: difficultyLevel,
          btnWidth1: 60.w,
          btnWidth2: 60.h,
        ),
        QuestionAreaItem(
          enabled: true,
          controller: controller,
          validator: validator,
          qText:
              "مثال :هذا النص هو مثال لنص يمكن أن يستبدل  مثال :هذا النص هو مثال لنص يمكن أن يستبدل ؟",
        ),
        20.ph,
        const AnswerTextWidget(),
        8.ph,
        QuestionAnswerDependingOnQuestionType(
          questionIndex: trueFalseQIndex,
          qtype: qType,
          essayQuestionAnswerConrtoller: essayQuestionController,
          // multipleChoicesControllers: multipleChoicesControllers,
          onMultipleChoiceTap: onMultipleChoiceTap,
        ),
        if (isDeletable)
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: onDeleteTap,
                child: Text(
                  "حذف السؤال",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 14,
                    color: MainColors.onError,
                  ),
                ),
              ),
              IconButton(
                onPressed: onDeleteTap,
                icon: Icon(
                  Icons.delete,
                  color: MainColors.onError,
                ),
              ),
            ],
          ),
      ],
    );
  }
}
