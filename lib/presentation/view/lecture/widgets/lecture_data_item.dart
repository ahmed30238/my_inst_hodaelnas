import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureData extends StatelessWidget {
  final String remainingTimeToLecture;
  final String host;

  const LectureData({super.key, required this.remainingTimeToLecture, required this.host});

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;

    return Container(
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                host,
                style: MainTextStyle.boldTextStyle(fontSize: 12),
              ),
              TextedContainer(
                width: 120.w,
                text: remainingTimeToLecture,
                containerColor: MainColors.onTertiary,
                maxLines: 1,
                textColor: MainColors.tertiary,
                radius: 16.r,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
