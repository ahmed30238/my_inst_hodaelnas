import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/working_schedule/widget/schedule_row_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScheduleDayItemShimmer extends StatelessWidget {
  const ScheduleDayItemShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: 10.h),
          child: SizedBox(
            width: 50.w,
            height: 20.h,
            child: const ShimmerWidget(),
          ),
        ),
        8.pw,
        SizedBox(
          height: 600.h,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              7,
              (index) => const ScheduleRowShimmer(),
            ),
          ),
        ),
      ],
    );
  }
}
