import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CancelReasonItem extends StatelessWidget {
  final bool isSelected;
  final String reason;
  final Function() onTap;
  const CancelReasonItem({
    super.key,
    required this.isSelected,
    required this.reason,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(12.r),
        height: 45.h,
        width: double.infinity,
        decoration: BoxDecoration(
          color: isSelected ? MainColors.surface : MainColors.background,
          borderRadius: 8.cr,
          border: Border.all(
            color: isSelected ? MainColors.primary : MainColors.surfaceVariant,
          ),
        ),
        child: Text(
          reason,
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: isSelected ? MainColors.primary : MainColors.onPrimary,
          ),
        ),
      ),
    );
  }
}
