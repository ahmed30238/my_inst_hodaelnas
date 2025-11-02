import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChooseLabelContainer extends StatelessWidget {
  final bool isSelected;
  final String label;
  final VoidCallback onTap;

  const ChooseLabelContainer({
    super.key,
    required this.label,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        width: double.infinity,
        height: 48.h,
        decoration: BoxDecoration(
          color: !isSelected
              ? MainColors.surfaceContainerHighest
              : MainColors.primaryLight,
          borderRadius: 16.cr,
        ),
        child: Align(
          alignment: Alignment.centerRight,
          child: Text(
            label,
            style: MainTextStyle.boldTextStyle(
              fontSize: 14,
              color: isSelected ? MainColors.primary : MainColors.onSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
