import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LectureLink extends StatelessWidget {
  const LectureLink({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 127.w,
      height: 80.h,
      decoration: BoxDecoration(
          color: MainColors.veryLightGrayFormField,
          borderRadius: BorderRadius.circular(12.r)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          12.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.r),
            child: Text(
              "الرابط",
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.grayTextColors,
              ),
            ),
          ),
          8.ph,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                MyImages.zoomIcon,
                height: 20.h,
                width: 20.w,
                fit: BoxFit.cover,
              ),
              4.pw,
              InkWell(
                onTap: () {},
                child: Text(
                  "Zoom Link",
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 14,
                    color: MainColors.blueTextColor,
                  ).copyWith(
                    decoration: TextDecoration.underline,
                    decorationColor: MainColors.blueMoreTextColor,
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