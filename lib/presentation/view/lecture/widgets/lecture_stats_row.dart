import 'package:eazifly/core/component/nested_avatar_container.dart';
import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/enums/lecture_states_enum.dart';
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
  final String sessionDuration;
  final List<String> studentImage;
  final String? stdName;
  final String? statusLabel;

  const LectureStats({
    super.key,
    required this.subscribedStudents,
    this.horizontalPadding,
    required this.state,
    this.titleText,
    this.downSideWidget,
    required this.sessionDuration,
    required this.studentImage,
    this.stdName,
    this.statusLabel,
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
                color: MainColors.inputFill,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    titleText ?? lectureStatsTitle(context)[index],
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.onSurfaceSecondary,
                    ),
                  ),
                  index == 0
                      ? studentImage.length == 1
                            ? Text(
                                stdName ?? "",
                                style: MainTextStyle.boldTextStyle(
                                  fontSize: 12,
                                ),
                              )
                            : NestedAvatarContainer(
                                number: subscribedStudents,
                                areaWidth: 60.w,
                                areaHeigt: 30.h,
                                image: studentImage,
                                alignment: MainAxisAlignment.center,
                                textColors: MainColors.onSecondary,
                                avatarHeigt: 24.h,
                                avatarWidth: 24.w,
                                textPadding: 3.w,
                              )
                      : index == 1
                      ? lectureStates(state, label: statusLabel)
                      : Text(
                          sessionDuration,
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 14,
                            color: MainColors.onSecondary,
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

Widget lectureStates(String state, {String? label}) {
  switch (state) {
    case "started":
      return TextedContainer(
        text: label ?? "منذ 3 دقائق",
        height: 28.h,
        width: 83.w,
        fontSize: 12,
        radius: 16.r,
        containerColor: MainColors.onError,
        textColor: MainColors.error,
      );
    case "pending":
      return Text(
        label ?? "12:30",
        style: MainTextStyle.boldTextStyle(
          fontSize: 14,
          color: MainColors.onSecondary,
        ),
      );
    case "ended":
      return TextedContainer(
        text: "تقرير المحاضرة",
        height: 28.h,
        width: 83.w,
        fontSize: 12,
        radius: 16.r,
        containerColor: MainColors.surfaceVariant,
        textColor: MainColors.onSurfaceSecondary,
      );
    case "finished":
      return TextedContainer(
        text: LectureStatesEnum.finished.localizedTitle(),
        height: 28.h,
        width: 83.w,
        fontSize: 12,
        radius: 16.r,
        containerColor: MainColors.error,
        textColor: MainColors.onError,
      );
    case "missed":
      return TextedContainer(
        text: LectureStatesEnum.missed.localizedTitle(),
        height: 28.h,
        width: 83.w,
        fontSize: 12,
        radius: 16.r,
        containerColor: MainColors.error,
        textColor: MainColors.onError,
      );
    case "canceled":
      return TextedContainer(
        text: LectureStatesEnum.canceled.localizedTitle(),
        height: 28.h,
        width: 122.w,
        fontSize: 12,
        radius: 16.r,
        containerColor: MainColors.onTertiary,
        textColor: MainColors.tertiary,
      );
    default:
      return const Text("Error");
  }
}
