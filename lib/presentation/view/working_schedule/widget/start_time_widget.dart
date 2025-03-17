import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StartTimeWidget extends StatelessWidget {
  final String startTime;
  final VoidCallback onTap;
  final Color? color;
  const StartTimeWidget({
    super.key,
    required this.onTap,
    required this.startTime,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 71.w,
        height: 42.h,
        decoration: BoxDecoration(
            color: color ?? MainColors.formFieldGrayBorderColor,
            borderRadius: BorderRadius.circular(8.r)),
        child: Text(
          startTime,
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: MainColors.blackText,
          ),
        ).center(),
      ),
    );
  }
}
