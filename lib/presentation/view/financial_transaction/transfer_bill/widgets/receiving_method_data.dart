import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReceivingMetodDataWidget extends StatelessWidget {
  const ReceivingMetodDataWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 92.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(right: 8.w),
            child: Text(
              "بيانات طريقة الإستقبال",
              style: MainTextStyle.mediumTextStyle(
                fontSize: 12,
                color: MainColors.onSurfaceSecondary,
              ),
            ),
          ),
          8.ph,
          Row(
            children: [
              Image.asset(MyImages.instaPay),
              Text(
                "أنستا باي",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                ),
              ),
              const Spacer(),
              Text(
                "01013514948".replaceRange(3, 7, "*****"),
                locale: const Locale("en"),
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}