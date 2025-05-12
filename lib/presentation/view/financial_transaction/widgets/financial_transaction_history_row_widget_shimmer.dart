import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FinancialTransactionHistoryRowWidgetShimmer extends StatelessWidget {
  const FinancialTransactionHistoryRowWidgetShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      height: 86.h,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                height: 25.h,
                width: 25.w,
                child: const ShimmerWidget(),
              ),
              SizedBox(
                height: 20.h,
                width: 25.w,
                child: const ShimmerWidget(),
              ),
            ],
          ),
          12.pw,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 80.w,
                height: 20.h,
                child: const ShimmerWidget(),
              ),
              8.ph,
              SizedBox(
                width: 120.w,
                height: 20.h,
                child: const ShimmerWidget(),
              ),
            ],
          ),
          const Spacer(),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(
                width: 60.w,
                height: 20.h,
                child: const ShimmerWidget(),
              ),
              12.ph,
              SizedBox(
                width: 80.w,
                height: 26.h,
                child: const ShimmerWidget(),
              ),
            ],
          ),
        ],
      ).center(),
    );
  }
}
