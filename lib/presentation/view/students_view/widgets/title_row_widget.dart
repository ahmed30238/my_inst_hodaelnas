import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TitleRowWidget extends StatelessWidget {
  const TitleRowWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!; // إضافة متغير lang
    return SizedBox(
      height: 33.h,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 120.w,
              child: Center(
                child: Text(
                  lang.studentName, // استخدام المتغير lang
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 11,
                    color: MainColors.onSurfaceSecondary,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 100.w,
              child: Center(
                child: Text(
                  lang.program, // استخدام المتغير lang
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 11,
                    color: MainColors.onSurfaceSecondary,
                  ),
                ),
              ),
            ),
            SizedBox(
              width: 100.w,
              child: Center(
                child: Text(
                  lang.nextAppointment, // استخدام المتغير lang
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 11,
                    color: MainColors.onSurfaceSecondary,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}