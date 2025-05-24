import 'package:eazifly/core/component/nested_avatar_container.dart';
import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/lecture/widgets/dummy_data.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureStats extends StatelessWidget {
  final double? horizontalPadding;
  final String? titleText;
  final String subscribedStudents;
  final String state;
  final Widget? downSideWidget;
  const LectureStats({
    super.key,
    required this.subscribedStudents,
    this.horizontalPadding,
    required this.state,
    this.titleText,
    this.downSideWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding ?? 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(
          3,
          (index) => Padding(
            padding: EdgeInsets.symmetric(horizontal: index == 1 ? 8.w : 0),
            child: Container(
              height: 80.h,
              width: 109.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.r),
                color: MainColors.veryLightGrayFormField,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    titleText ?? lectureStatsTitle[index],
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.grayTextColors,
                    ),
                  ),
                  index == 0
                      ? NestedAvatarContainer(
                          number: subscribedStudents,
                          areaWidth: 60.w,
                          areaHeigt: 30.h,
                          alignment: MainAxisAlignment.center,
                          textColors: MainColors.blackText,
                          avatarHeigt: 24.h,
                          avatarWidth: 24.w,
                          textPadding: 3.w,
                        )
                      : index == 1
                          ? lectureStates(state)
                          : Text(
                              lectureStatsSubTitles[index],
                              style: MainTextStyle.boldTextStyle(
                                fontSize: 14,
                                color: MainColors.blackText,
                              ),
                            ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// enum LectureStatesEnum {
//   finished,
//   ended,
//   started,
//   pending,
// }

Widget lectureStates(String state) {
  switch (state) {
    case "started":
      return TextedContainer(
        text: "منذ 3 دقائق",
        height: 28.h,
        width: 83.w,
        fontSize: 12,
        radius: 16.r,
        containerColor: MainColors.lightRed,
        textColor: MainColors.red,
      );
    case "pending":
      return Text(
        lectureStatsSubTitles[1],
        style: MainTextStyle.boldTextStyle(
          fontSize: 14,
          color: MainColors.blackText,
        ),
      );
    case "ended":
      return TextedContainer(
        text: "تقرير المحاضرة",
        height: 28.h,
        width: 83.w,
        fontSize: 12,
        radius: 16.r,
        containerColor: MainColors.lightRed,
        textColor: MainColors.red,
      );
    case "finished":
      return TextedContainer(
        text: "انتهت",
        height: 28.h,
        width: 83.w,
        fontSize: 12,
        radius: 16.r,
        containerColor: MainColors.lightRed,
        textColor: MainColors.red,
      );
    case "cancelled":
      return TextedContainer(
        text: "انتهت",
        height: 28.h,
        width: 83.w,
        fontSize: 12,
        radius: 16.r,
        containerColor: MainColors.lightRed,
        textColor: MainColors.red,
      );
    default:
      return const Text("Error");
  }
}
