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
                  // border: Border.all(
                  //   color: isValid && !hasOverlap
                  //       ? MainColors.transparentColor
                  //       : MainColors.red,
                  // ),
                  // color: isValid && !hasOverlap
                  //     ? MainColors.grayBorderColor
                  //     : MainColors.white,
                  borderRadius: 8.cr,
                ),
                child: const ShimmerWidget().center(),
              ),
              12.pw,
              Container(
                width: 71.w,
                height: 42.h,
                decoration: BoxDecoration(
                  // border: Border.all(
                  //     color: isValid && !hasOverlap
                  //         ? MainColors.transparentColor
                  //         : MainColors.red),
                  // color: isValid && !hasOverlap
                  //     ? MainColors.grayBorderColor
                  //     : MainColors.white,
                  borderRadius: 8.cr,
                ),
                child: const ShimmerWidget().center(),
              ),
              10.pw,
              // isditable
              //     ? Padding(
              //         padding: EdgeInsets.only(top: 0.h),
              //         child: InkWell(
              //           onTap: () {
              //             if (cubit
              //                 .dayAppointmentList[dayIndex ?? 0].isNotEmpty) {
              //               cubit.removeLastItem(dayIndex ?? 0, index);
              //             } else {
              //               cubit.changeFreeDayState();
              //             }
              //           },
              //           child: Icon(
              //             Icons.close,
              //             size: 18.r,
              //           ),
              //         ),
              //       )
              //     : 0.ph,
            ],
          ),
        ],
      ),
    );
  }
}
