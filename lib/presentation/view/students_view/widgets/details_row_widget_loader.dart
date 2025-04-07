import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/presentation/view/students_view/widgets/std_tile_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DetailsRowWidgetShimmer extends StatelessWidget {
  const DetailsRowWidgetShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        itemBuilder: (context, index) => const DetailsRowWidgetLoader(),
        separatorBuilder: (context, index) => 10.ph,
        itemCount: 4,
      ),
    );
  }
}

class DetailsRowWidgetLoader extends StatelessWidget {
  const DetailsRowWidgetLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        12.ph,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: SizedBox(
            height: 50.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const StudentTitleLoader(),
                SizedBox(
                  width: 100.w,
                  height: 20.h,
                  child: const ShimmerWidget(),
                ),
                SizedBox(
                  width: 100.w,
                  height: 20.h,
                  child: const ShimmerWidget(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
