import 'package:eazifly/core/component/nested_avatar_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/test_delivery/widget/tests.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeliveryScreen extends StatelessWidget {
  const DeliveryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 4.h),
      child: TestAndDeliveryScreenContainer(
        containerChild: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              16.ph,
              const TestAndDeliveryContentTitleLine(
                titleText: "واجب الرياضيات للصف السادس الإبتدائي",
              ),
              12.ph,
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 165.5.w,
                    height: 49.h,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "عدد الأسئلة",
                          style: MainTextStyle.mediumTextStyle(
                            fontSize: 12,
                            color: MainColors.grayTextColors,
                          ),
                        ),
                        8.ph,
                        Text(
                          "3 سؤال",
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 14,
                            color: MainColors.blackText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  10.pw,
                  SizedBox(
                    height: 60.h,
                    width: 165.5.w,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          "الطلاب",
                          style: MainTextStyle.mediumTextStyle(
                              fontSize: 12, color: MainColors.grayTextColors),
                        ),
                        8.ph,
                        SizedBox(
                          width: 125.w,
                          height: 32.h,
                          child: NestedAvatarContainer(
                            avatarHeigt: 32.h,
                            avatarWidth: 32.w,
                            areaHeigt: 35.h,
                            areaWidth: 100.w,
                            avatar1Padding: 20.w,
                            avatar2Padding: 40.w,
                            textPadding: 30.w,
                            textColors: MainColors.blueMoreTextColor,
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
