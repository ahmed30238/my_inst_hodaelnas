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
                  "إسم الطالب",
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
                  "البرنامج",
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
                  " الموعد القادم",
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