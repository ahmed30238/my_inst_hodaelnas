import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TestAndDeliveryScreenContainer extends StatelessWidget {
  final Widget containerChild;
  final VoidCallback? onTap;
  const TestAndDeliveryScreenContainer({
    super.key,
    required this.containerChild,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        constraints: BoxConstraints(
          minHeight: 60.h,
        ),
        // height: 130.h,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: MainColors.veryLightGrayFormField,
        ),
        child: containerChild,
      ),
    );
  }
}
