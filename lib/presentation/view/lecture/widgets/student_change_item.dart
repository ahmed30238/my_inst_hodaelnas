import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StudentsChangeItem extends StatelessWidget {
  const StudentsChangeItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 1,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        width: double.infinity,
        height: 60.h,
        decoration: const BoxDecoration(
          color: MainColors.veryLightGrayFormField,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SvgPicture.asset(MyImages.filledArrowRight),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "أحمد ياسر",
                  style: MainTextStyle.boldTextStyle(fontSize: 12),
                ),
                Text(
                  "5/2",
                  style: MainTextStyle.boldTextStyle(fontSize: 14),
                ),
              ],
            ),
            SvgPicture.asset(MyImages.filledArrowLeft),
          ],
        ),
      ),
    );
  }
}