import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/enums/student_success_status.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';

class ExamBodyCustomTrailing extends StatelessWidget {
  final String statusString;
  final bool? isNewQuiz;
  final String studentMark;
  final String fullMark;

  const ExamBodyCustomTrailing({
    super.key,
    this.isNewQuiz = false,
    required this.statusString,
    required this.studentMark,
    required this.fullMark,
  });

  @override
  Widget build(BuildContext context) {
    final StudentStatus status = StudentStatus.newQuiz;

    return Column(
      children: [
        CustomMaterialButton(
          color: studentStatus(status).containerColor,
          textColor: studentStatus(status).textColor,
          text: studentStatus(status).text,
        ),
        !isNewQuiz!
            ? Text(
                "$fullMark / $studentMark",
                style: MainTextStyle.boldTextStyle(fontSize: 12),
              )
            : 0.ph,
      ],
    );
  }
}
