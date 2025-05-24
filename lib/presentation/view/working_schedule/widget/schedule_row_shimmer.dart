import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScheduleRowShimmer extends StatelessWidget {
  const ScheduleRowShimmer({
    super.key,
  });
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 71.w,
                height: 42.h,
                decoration: BoxDecoration(
                  borderRadius: 8.cr,
                ),
                child: const ShimmerWidget().center(),
              ),
              12.pw,
              Container(
                width: 71.w,
                height: 42.h,
                decoration: BoxDecoration(
                  borderRadius: 8.cr,
                ),
                child: const ShimmerWidget().center(),
              ),
              10.pw,
            ],
          ),
        ],
      ),
    );
  }
}
