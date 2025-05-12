import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransactionWidget extends StatelessWidget {
  final String state;
  const TransactionWidget({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    switch (state) {
      case "pending":
        return TextedContainer(
          text: "جاري المراجعة",
          radius: 55.r,
          width: 102.w,
          fontSize: 12,
        );
      case "succeeded":
        return TextedContainer(
          text: "نجح",
          radius: 55.r,
          width: 60.w,
          containerColor: MainColors.lightgreenTeal,
          height: 26.h,
          textColor: MainColors.greenTeal,
          fontSize: 12,
        );
      case "failed":
        return TextedContainer(
          text: "فشل",
          radius: 55.r,
          width: 60.w,
          fontSize: 12,
          containerColor: MainColors.lightRed,
          height: 26.h,
          textColor: MainColors.red,
        );
      default:
        return Text(
          "Error",
          style: MainTextStyle.boldTextStyle(
            fontSize: 11,
            color: MainColors.red,
          ),
        );
    }
  }
}
