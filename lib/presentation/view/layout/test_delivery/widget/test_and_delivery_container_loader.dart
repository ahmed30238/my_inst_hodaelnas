import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TestAndDeliveryScreenContainerLoader extends StatelessWidget {
  final Widget containerChild;
  const TestAndDeliveryScreenContainerLoader({
    super.key,
    required this.containerChild,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130.h,
      width: 375.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: MainColors.veryLightGrayFormField,
      ),
      child: containerChild,
    );
  }
}
