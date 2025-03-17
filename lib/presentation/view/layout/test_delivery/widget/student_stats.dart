import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/dummy_stud_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StudentStats extends StatelessWidget {
  final double? horizontalPadding;
  final String? titleText;
  final Widget? downSideWidget;
  const StudentStats({
    super.key,
    this.horizontalPadding,
    this.titleText,
    this.downSideWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding ?? 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          3,
          (index) => Padding(
            padding: EdgeInsets.symmetric(horizontal: index == 1 ? 8.w : 0),
            child: Container(
              height: 80.h,
              width: 109.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                color: MainColors.veryLightGrayFormField,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    titleText ?? dataList[index].evaluationTitle,
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.grayTextColors,
                    ),
                  ),
                  downSideWidget ??
                      Text(
                        dataList[index].percentage,
                        style: MainTextStyle.boldTextStyle(
                          fontSize: 12,
                          color: index == 2
                              ? MainColors.blueTextColor
                              : MainColors.blackText,
                        ),
                      ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
