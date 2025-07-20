import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StudentsChangeItem extends StatelessWidget {
  final Color? containerColor;
  final MainAxisAlignment? alignment;
  final double? height;
  final String studentName;
  final VoidCallback? onNextTap;
  final VoidCallback? onPreviousTap;
  final int currentStudent;
  final int allStudentLength;

  const StudentsChangeItem({
    super.key,
    this.containerColor,
    required this.studentName,
    required this.currentStudent,
    required this.allStudentLength,
    this.onNextTap,
    this.onPreviousTap,
    this.alignment,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 1,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        width: double.infinity,
        height: height ?? 60.h,
        decoration: BoxDecoration(
          color: containerColor ?? MainColors.veryLightGrayFormField,
        ),
        child: Row(
          mainAxisAlignment: alignment ?? MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: onNextTap,
              child: SvgPicture.asset(
                MyImages.filledArrowRight,
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  studentName,
                  style: MainTextStyle.boldTextStyle(fontSize: 12),
                ),
                Text(
                  "$allStudentLength/$currentStudent",
                  style: MainTextStyle.boldTextStyle(fontSize: 14),
                ),
              ],
            ),
            GestureDetector(
              onTap: onPreviousTap,
              child: SvgPicture.asset(
                MyImages.filledArrowLeft,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
