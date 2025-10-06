import 'package:eazifly/core/component/essay_question_area.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/data/models/quiz/get_quiz_users_answers_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EssayQuestionDisplayWidget extends StatelessWidget {
  final String level;
  final int questionNumber;
  final String type;
  final String title;
  final GetQuizUsersAnswersAnswerModel? studentAnswer;

  const EssayQuestionDisplayWidget({
    super.key,
    required this.level,
    required this.questionNumber,
    required this.type,
    required this.title,
    this.studentAnswer,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;

    Color answerColor = Colors.grey;
    String answerText = "لم يُجب على هذا السؤال";
    bool hasAnswer = false;

    if (studentAnswer?.answer != null &&
        studentAnswer!.answer.toString().trim().isNotEmpty) {
      hasAnswer = true;
      answerText = studentAnswer?.answer.toString() ?? "";

      if (studentAnswer?.mark != null) {
        final mark = double.tryParse(studentAnswer?.mark ?? "0.0") ?? 0;
        answerColor = mark > 0 ? MainColors.success : MainColors.secondary;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        EssayQuestionWidget(
          level: level,
          questionNumber: questionNumber,
          type: type,
          controller: TextEditingController(text: title),
        ),
        16.ph,
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(16.w),
          decoration: BoxDecoration(
            color: answerColor.withValues(alpha: 0.1),
            border: Border.all(color: answerColor, width: 1.5),
            borderRadius: 12.cr,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    hasAnswer
                        ? (answerColor == MainColors.success
                              ? Icons.check_circle
                              : Icons.error)
                        : Icons.help_outline,
                    color: answerColor,
                    size: 16.sp,
                  ),
                  8.pw,
                  Text(
                    "${lang.studentAnswer}:",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: answerColor,
                    ),
                  ),
                ],
              ),
              12.ph,
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(12.w),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Text(
                  answerText,
                  style: MainTextStyle.regularTextStyle(
                    fontSize: 12,
                    color: hasAnswer ? Colors.black87 : Colors.grey.shade600,
                  ),
                  textAlign: TextAlign.right,
                ),
              ),
              if (studentAnswer?.mark != null) ...[
                12.ph,
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 6.h,
                  ),
                  decoration: BoxDecoration(
                    color: answerColor,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Text(
                    "${lang.mark}: ${studentAnswer!.mark}",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 10,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        24.ph,
      ],
    );
  }
}
