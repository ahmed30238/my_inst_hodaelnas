import 'package:eazifly/core/component/nested_avatar_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TestScreen extends StatelessWidget {
  const TestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const TestAndDeliveryScreenContainer(
      containerChild: TestContainerContentWidget(
        titleText: "إمتحان الصف  السادس الإبتدائي",
      ),
      // titleText: "إمتحان الصف  السادس الإبتدائي",
    );
  }
}

class TestAndDeliveryScreenContainer extends StatelessWidget {
  final Widget containerChild;
  const TestAndDeliveryScreenContainer({
    super.key,
    required this.containerChild,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130.h,
      width: 375.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: MainColors.veryLightGrayFormField,
      ),
      child: containerChild,
    );
  }
}

class TestContainerContentWidget extends StatelessWidget {
  final String titleText;
  const TestContainerContentWidget({
    super.key,
    required this.titleText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          16.ph,
          TestAndDeliveryContentTitleLine(
            titleText: titleText,
          ),
          16.ph,
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "الطلاب المسجلة ( 12 طالب )",
                    style: MainTextStyle.mediumTextStyle(
                      fontSize: 12,
                      color: MainColors.grayTextColors,
                    ),
                  ),
                  Text(
                    "الطلاب المكتملة ( 5 طالب )",
                    style: MainTextStyle.mediumTextStyle(
                      fontSize: 12,
                      color: MainColors.grayTextColors,
                    ),
                  ),
                ],
              ),
              10.ph,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  2,
                  (index) => NestedAvatarContainer(
                    avatarHeigt: 32.h,
                    avatarWidth: 32.w,
                    areaHeigt: 35.h,
                    areaWidth: 100.w,
                    avatar1Padding: 20.w,
                    avatar2Padding: 40.w,
                    textPadding: 2.w,
                    textColors: MainColors.blueMoreTextColor,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class TestAndDeliveryContentTitleLine extends StatelessWidget {
  final String titleText;
  const TestAndDeliveryContentTitleLine({
    super.key,
    required this.titleText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            titleText,
            overflow: TextOverflow.ellipsis,
            style: MainTextStyle.boldTextStyle(fontSize: 14),
          ),
        ),
        Container(
          width: 59.w,
          height: 26.h,
          decoration: BoxDecoration(
            color: MainColors.lightRed,
            borderRadius: BorderRadius.circular(55.r),
          ),
          child: Center(
            child: Text(
              "جديد",
              style: MainTextStyle.boldTextStyle(
                color: MainColors.red,
                fontSize: 14,
              ),
            ),
          ),
        )
      ],
    );
  }
}
