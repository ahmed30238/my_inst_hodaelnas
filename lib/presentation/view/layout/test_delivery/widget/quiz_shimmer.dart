import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuizShimmer extends StatelessWidget {
  const QuizShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            SizedBox(
              width: 20.w,
              height: 20.h,
              child: const ShimmerWidget(),
            ),
            8.pw,
            SizedBox(
              width: 80.w,
              height: 20.h,
              child: const ShimmerWidget(),
            ),
            const Spacer(),
            SizedBox(
              width: 75.w,
              height: 30.h,
              child: const ShimmerWidget(),
            ),
            8.pw,
            SizedBox(
              width: 75.w,
              height: 30.h,
              child: const ShimmerWidget(),
            ),
          ],
        ),
        Material(
          elevation: 1.w,
          child: Container(
            padding: EdgeInsets.all(10.r),
            width: double.infinity,
            constraints: BoxConstraints(
              maxHeight: 44.h,
            ),
            decoration: const BoxDecoration(
              color: MainColors.veryLightGrayFormField,
            ),
            child: SizedBox(
              width: 343.w,
              height: 48.h,
              child: const ShimmerWidget(),
            ),
          ),
        ),
        16.ph,
        SizedBox(
          width: 35.w,
          height: 20.h,
          child: const ShimmerWidget(),
        ),
        Material(
          elevation: 1.w,
          child: Container(
            padding: EdgeInsets.all(10.r),
            width: double.infinity,
            constraints: BoxConstraints(
              maxHeight: 44.h,
            ),
            decoration: const BoxDecoration(
              color: MainColors.veryLightGrayFormField,
            ),
            child: SizedBox(
              width: 343.w,
              height: 48.h,
              child: const ShimmerWidget(),
            ),
          ),
        ),
      ],
    );
  }
}

class QuizListShimmer extends StatelessWidget {
  const QuizListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400.h,
      child: ListView.separated(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        itemBuilder: (context, index) => const QuizShimmer(),
        separatorBuilder: (context, index) => 16.ph,
        itemCount: 2,
      ),
    );
  }
}
