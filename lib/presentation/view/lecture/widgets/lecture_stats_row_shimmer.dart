import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureStatsShimmer extends StatelessWidget {
  const LectureStatsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 0.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          3,
          (index) => Padding(
            padding: EdgeInsets.symmetric(horizontal: index == 1 ? 8.w : 0),
            child: Container(
              height: 80.h,
              width: 109.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                color: MainColors.veryLightGrayFormField,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    height: 20.h,
                    width: 80.w,
                    child: const ShimmerWidget(),
                  ),
                  SizedBox(
                    height: 20.h,
                    width: 80.w,
                    child: const ShimmerWidget(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
