import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionAreaItem extends StatelessWidget {
  final String qText;
  final double? minHeight;
  const QuestionAreaItem({
    required this.qText,
    this.minHeight,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 1.w,
      child: Container(
        padding: EdgeInsets.all(10.r),
        width: double.infinity,
        constraints: BoxConstraints(
          minHeight: minHeight ?? 44.h,
        ),
        // height: height ?? 44.h,
        decoration: const BoxDecoration(
          color: MainColors.veryLightGrayFormField,
        ),
        child: Align(
          alignment: Alignment.centerRight,
          child: Text(
            qText,
            style: MainTextStyle.mediumTextStyle(
              fontSize: 12,
            ),
            // textAlign: TextAlign.right,
          ),
        ),
      ),
    );
  }
}
