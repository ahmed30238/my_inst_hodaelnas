import 'package:eazifly/core/component/horizntal_divider.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class DoughnutExplanationItem extends StatelessWidget {
  final String? lecState;
  final Color? dotColor;
  final String? percent;
  final String? numberText;
  const DoughnutExplanationItem({
    super.key,
    this.dotColor,
    this.lecState,
    this.numberText,
    this.percent,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 60.w,
                height: 32.h,
                decoration: BoxDecoration(
                  border: Border.all(
                      color: MainColors.grayBorderColor, width: 1.5.w),
                  borderRadius: 32.cr,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 5.r,
                      backgroundColor: dotColor,
                    ).center(),
                    8.pw,
                    Text(
                      lecState ?? "",
                      style: MainTextStyle.boldTextStyle(fontSize: 12),
                    ).center()
                  ],
                ),
              ),
              Text(
                numberText ?? "",
                style: MainTextStyle.boldTextStyle(fontSize: 14),
              ),
              Text(
                percent ?? "",
                style: MainTextStyle.boldTextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
        const CustomHorizontalDivider()
      ],
    );
  }
}