import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class DeliveriesShimmerItem extends StatelessWidget {
  const DeliveriesShimmerItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: const Color(0xFFeaeaea),
      highlightColor: const Color(0xFFF8F8F8),
      period: const Duration(milliseconds: 1000),
      direction: ShimmerDirection.rtl,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Row(
          children: [
            // Icon box
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            SizedBox(width: 12.w),
            // Title and subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 150.w,
                    height: 12.h,
                    color: Colors.white,
                  ),
                  SizedBox(height: 8.h),
                  Container(
                    width: 100.w,
                    height: 12.h,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            // Trailing
            Container(
              width: 60.w,
              height: 20.h,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}

class AssignmentsShimmerList extends StatelessWidget {
  const AssignmentsShimmerList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300.h,
      child: ListView.separated(
          itemBuilder: (context, index) => const DeliveriesShimmerItem(),
          separatorBuilder: (context, index) => 10.ph,
          itemCount: 4),
    );
  }
}
