import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_screenutil/flutter_screenutil.dart';
class LectureData extends StatelessWidget {
  final String remainingTimeToLecture;
  const LectureData({
    super.key,
    required this.remainingTimeToLecture,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200.w,
      height: 80.h,
      decoration: BoxDecoration(
          color: MainColors.veryLightGrayFormField,
          borderRadius: BorderRadius.circular(12.r)),
      child: Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          12.ph,
          Text(
            "بيانات المحاضرة",
            style: MainTextStyle.boldTextStyle(
              fontSize: 12,
              color: MainColors.grayTextColors,
            ),
          ),
          8.ph,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                "عبر تطبيق زوم",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 12,
                ),
              ),
              TextedContainer(
                width: 120.w,
                text: remainingTimeToLecture,
                containerColor: MainColors.lightYellow,
                maxLines: 1,
                textColor: MainColors.yellow,
                radius: 16.r,
              ),
            ],
          ),
        ],
      ),
    );
  }
}