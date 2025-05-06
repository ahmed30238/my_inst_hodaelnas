import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EndTimeWidget extends StatelessWidget {
  final String endTime;
  final VoidCallback? onTap;
  final Color? color;
  final bool isValid;
  final bool hasOverlap;
  const EndTimeWidget({
    super.key,
    this.onTap,
    required this.endTime,
    required this.isValid,
    required this.hasOverlap,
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
          border: Border.all(
              color: isValid && !hasOverlap
                  ? MainColors.transparentColor
                  : MainColors.red),
          color: isValid && !hasOverlap
              ? MainColors.grayBorderColor
              : MainColors.white,
          borderRadius: BorderRadius.circular(
            8.r,
          ),
        ),
        child: Text(
          endTime,
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: MainColors.blackText,
          ),
        ).center(),
      ),
    );
  }
}
