import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/statistics/widgets/icon_text_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class UpperDoubleContainerRow extends StatelessWidget {
  const UpperDoubleContainerRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              height: 88.h,
              decoration: BoxDecoration(
                borderRadius: 8.cr,
                color: MainColors.veryLightGrayFormField,
                border: Border.all(
                  color: MainColors.grayBorderColor,
                ),
              ),
              child: Column(
                children: [
                  const IconTextRow(
                    icon: MyImages.peopleColored,
                    text: "مستخدم حالي",
                  ),
                  10.ph,
                  IconTextRow(
                    icon: MyImages.fallingArrow,
                    text: "244",
                    iconColor: MainColors.red,
                    textStyle: MainTextStyle.boldTextStyle(
                      fontSize: 18,
                    ),
                  )
                ],
              ),
            ),
          ),
          9.pw,
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              height: 88.h,
              decoration: BoxDecoration(
                borderRadius: 8.cr,
                color: MainColors.veryLightGrayFormField,
                border: Border.all(
                  color: MainColors.grayBorderColor,
                ),
              ),
              child: Column(
                children: [
                  const IconTextRow(
                    icon: MyImages.broadcasting,
                    text: "إجمالي عدد اللقاءات",
                    iconColor: MainColors.red,
                  ),
                  10.ph,
                  IconTextRow(
                    icon: MyImages.risingArrow,
                    text: "244",
                    iconColor: MainColors.greenTeal,
                    textStyle: MainTextStyle.boldTextStyle(
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}