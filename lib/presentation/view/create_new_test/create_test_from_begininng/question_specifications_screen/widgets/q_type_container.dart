import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class ChooseLabelContainer extends StatelessWidget {
  final bool isSelected;
  final String label;
  const ChooseLabelContainer({
    super.key,
    required this.label,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 32.w),
      width: double.infinity,
      height: 48.h,
      decoration: BoxDecoration(
        color: !isSelected
            ? MainColors.formFieldgrayfillColor
            : MainColors.lightblue,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Align(
        alignment: Alignment.centerRight,
        child: Text(
          label,
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: isSelected ? MainColors.blueTextColor : MainColors.blackText,
          ),
        ),
      ),
    );
  }
}