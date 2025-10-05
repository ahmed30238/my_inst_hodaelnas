import 'package:eazifly/core/component/shimmer_widget.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SessionDataContainerShimmer extends StatelessWidget {
  const SessionDataContainerShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 200.w,
          height: 80.h,
          decoration: BoxDecoration(
            color: MainColors.inputFill,
            borderRadius: 12.cr,
          ),
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [
              12.ph,
              Text(
                lang.lectureData,
                style: MainTextStyle.boldTextStyle(
                  fontSize: 12,
                  color: MainColors.onSurfaceSecondary,
                ),
              ),
              8.ph,
              SizedBox(height: 15.h, width: 180.w, child: ShimmerWidget()),
            ],
          ),
        ),

        16.pw,
        Container(
          width: 127.w,
          height: 80.h,
          decoration: BoxDecoration(
            color: MainColors.inputFill,
            borderRadius: 12.cr,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              12.ph,
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.r),
                child: Text(
                  lang.link,
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                    color: MainColors.onSurfaceSecondary,
                  ),
                ),
              ),
              8.ph,
              SizedBox(height: 15.h, width: 120.w, child: ShimmerWidget()),
            ],
          ),
        ),
      ],
    );
  }
}
