import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/data/models/home/edit/quizzes/get_quiz_model.dart';
import 'package:eazifly/data/models/quiz/get_quiz_users_answers_model.dart';
import 'package:eazifly/presentation/view/edit_quiz_qustions/view/edit_question_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChoiceWidgetsBuilder {
  static List<Widget> buildChoiceWidgets(
    List<GetQuizOptionModel> options, {
    bool isTrueFalse = false,
    GetQuizUsersAnswersAnswerModel? studentAnswer,
  }) {
    return List.generate(
      options.length,
      (index) {
        final option = options[index];
        final isCorrectAnswer = option.optionStatus == "correct";
        final isStudentChoice = studentAnswer?.questionOptionId == option.id.toString();
        final symbol = answersSymbols[index];

        // تحديد لون وحالة الخيار
        Color optionColor = Colors.grey.shade400;
        Color backgroundColor = Colors.transparent;
        bool showBorder = false;
        IconData? statusIcon;
        
        if (isStudentChoice && isCorrectAnswer) {
          // إجابة الطالب صحيحة
          optionColor = MainColors.success;
          backgroundColor = MainColors.success.withValues(alpha: 0.1);
          showBorder = true;
          statusIcon = Icons.check_circle;
        } else if (isStudentChoice && !isCorrectAnswer) {
          // إجابة الطالب خاطئة
          optionColor = MainColors.error;
          backgroundColor = MainColors.error.withValues(alpha: 0.1);
          showBorder = true;
          statusIcon = Icons.cancel;
        } else if (!isStudentChoice && isCorrectAnswer) {
          // الإجابة الصحيحة (لم يختارها الطالب)
          optionColor = MainColors.success;
          backgroundColor = MainColors.success.withValues(alpha: 0.05);
          statusIcon = Icons.check_circle_outline;
        }

        return Padding(
          padding: EdgeInsets.symmetric(
            vertical: isTrueFalse ? 6.h : 8.h,
          ),
          child: Container(
            decoration: BoxDecoration(
              border: showBorder ? Border.all(color: optionColor, width: 2.w) :
                     (isCorrectAnswer ? Border.all(color: optionColor, width: 1.w) : null),
              borderRadius: BorderRadius.circular(12.r),
              color: backgroundColor,
            ),
            child: Padding(
              padding: EdgeInsets.all(showBorder ? 8.w : 4.w),
              child: Row(
                children: [
                  Expanded(
                    child: MultipleChoiceWidget(
                      width: 250.w,
                      enabled: false,
                      isSelected: isCorrectAnswer || isStudentChoice,
                      controller: TextEditingController(text: option.title ?? ""),
                      symbol: symbol,
                    ),
                  ),
                  if (statusIcon != null) ...[
                    8.pw,
                    Icon(
                      statusIcon,
                      color: optionColor,
                      size: 20.sp,
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}