import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StartTimeWidget extends StatelessWidget {
  const StartTimeWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 71.w,
      height: 42.h,
      decoration: BoxDecoration(
          color: MainColors.formFieldGrayBorderColor,
          borderRadius: BorderRadius.circular(8.r)),
      child: Text(
        "11 : 00",
        style: MainTextStyle.boldTextStyle(
          fontSize: 14,
          color: MainColors.blackText,
        ),
      ).center(),
    );
  }
}