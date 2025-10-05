import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/images/my_images.dart';

class StudentChangeItemShimmer extends StatelessWidget {
  const StudentChangeItemShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 1,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        width: double.infinity,
        height: 60.h,
        decoration: BoxDecoration(color: MainColors.inputFill),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(child: SvgPicture.asset(MyImages.filledArrowRight)),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(width: 100.w, height: 10.h, child: ShimmerWidget()),
                SizedBox(width: 100.w, height: 10.h, child: ShimmerWidget()),
              ],
            ),
            GestureDetector(child: SvgPicture.asset(MyImages.filledArrowLeft)),
          ],
        ),
      ),
    );
  }
}
