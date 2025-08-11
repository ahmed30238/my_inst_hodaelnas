import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SenderDataDetails extends StatelessWidget {
  const SenderDataDetails({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 16.h),
      height: 83.h,
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                width: 159.w,
                child: Text(
                  "الراسل",
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 12,
                    color: MainColors.onSurfaceSecondary,
                  ),
                ),
              ),
              24.pw,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                width: 159.w,
                child: Text(
                  "المبلغ",
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 12,
                    color: MainColors.onSurfaceSecondary,
                  ),
                ),
              ),
            ],
          ),
          8.ph,
          Row(
            children: [
              SizedBox(
                width: 159.w,
                child: Text(
                  "شركة إيزيفلاي",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 14,
                    color: MainColors.onSecondary,
                  ),
                ),
              ),
              24.pw,
              SizedBox(
                width: 159.w,
                child: Text(
                  "2000 ج.م",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 14,
                    color: MainColors.onSecondary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
