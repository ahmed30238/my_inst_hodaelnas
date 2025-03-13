import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/dummy_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RowTexts extends StatelessWidget {
  final StudentDataModel model;
  final TextStyle? style;
  final bool? attendancePercent;
  const RowTexts({
    super.key,
    required this.model,
    this.style,
    this.attendancePercent = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 33.h,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ...List.generate(
              4,
              (index) => SizedBox(
                width: 76.75.w,
                child: Center(
                  child: Text(
                    index == 0
                        ? model.name
                        : index == 1
                            ? model.age
                            : index == 2
                                ? model.renewalDate
                                : model.attendancePrecent,
                    style: style?.copyWith(
                          color: index == 3 ? MainColors.blueTextColor : null,
                        ) ??
                        MainTextStyle.mediumTextStyle(
                          fontSize: 12,
                          color: MainColors.grayTextColors,
                        ),
                  ),
                ),
              ),
            ),
            // SizedBox(
            //   width: 76.75.w,
            //   child: Center(
            //     child: Text(
            //       text1,
            //       style: MainTextStyle.mediumTextStyle(
            //         fontSize: 12,
            //         color: MainColors.grayTextColors,
            //       ),
            //     ),
            //   ),
            // ),
            // SizedBox(
            //   width: 76.75.w,
            //   child: Center(
            //     child: Text(
            //       text2,
            //       style: MainTextStyle.mediumTextStyle(
            //         fontSize: 12,
            //         color: MainColors.grayTextColors,
            //       ),
            //     ),
            //   ),
            // ),
            // SizedBox(
            //   width: 76.75.w,
            //   child: Center(
            //     child: Text(
            //       text3,
            //       style: MainTextStyle.mediumTextStyle(
            //         fontSize: 12,
            //         color: MainColors.grayTextColors,
            //       ),
            //     ),
            //   ),
            // ),
            // SizedBox(
            //   width: 76.75.w,
            //   child: Center(
            //     child: Text(
            //       text4,
            //       style: style ??
            //           MainTextStyle.mediumTextStyle(
            //             fontSize: 12,
            //             color: MainColors.grayTextColors,
            //           ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}