import 'package:eazifly/core/component/image_conainer.dart';
import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StudentTitleLoader extends StatelessWidget {
  const StudentTitleLoader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120.w,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ImageContainer(
            containerWidth: 40.w,
            containerHeight: 40.h,
            radius: 16.r,
            child: const ShimmerWidget(),
          ),
          8.pw,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ShimmerWidget().sizedBox(height: 20.h, width: 60.w),
                4.ph,
                const ShimmerWidget().sizedBox(height: 20.h, width: 20.w),
              ],
            ),
          )
        ],
      ),
    );
  }
}
