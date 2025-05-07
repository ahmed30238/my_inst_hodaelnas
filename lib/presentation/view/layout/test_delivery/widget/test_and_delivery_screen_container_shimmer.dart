import 'package:eazifly/core/component/nested_avatar_container.dart';
import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TestAndDeliveryScreenContainerShimmer extends StatelessWidget {
  const TestAndDeliveryScreenContainerShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130.h,
      width: 375.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: MainColors.veryLightGrayFormField,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            16.ph,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 200.w,
                  height: 20.h,
                  child: const ShimmerWidget(),
                ),
                Container(
                  width: 59.w,
                  height: 26.h,
                  decoration: BoxDecoration(
                    color: MainColors.lightRed,
                    borderRadius: 55.cr,
                  ),
                  child: const ShimmerWidget().center(),
                )
              ],
            ),
            16.ph,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: List.generate(
                2,
                (index) => Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 150.w,
                      height: 21.h,
                      child: const ShimmerWidget(),
                    ),
                    4.ph,
                    const NestedAvatarContainerShimmer().center(),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
