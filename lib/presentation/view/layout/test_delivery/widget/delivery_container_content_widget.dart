import 'package:eazifly/core/component/nested_avatar_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/text_delivery_content_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeliveryContainerContentWidget extends StatelessWidget {
  final String numberOfQuestion;
  final String titleText;
  final String numberofStudents;
  final String status;
  const DeliveryContainerContentWidget({
    super.key,
    required this.numberOfQuestion,
    required this.titleText,
    required this.status,
    required this.numberofStudents,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          16.ph,
          TestAndDeliveryContentTitleLine(
            status: status,
            titleText: titleText,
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
                      "$numberOfQuestion سؤال",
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
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "الطلاب",
                      style: MainTextStyle.mediumTextStyle(
                        fontSize: 12,
                        color: MainColors.grayTextColors,
                      ),
                    ),
                    8.ph,
                    SizedBox(
                      width: 85.w,
                      height: 32.h,
                      child: Center(
                        child: NestedAvatarContainer(
                          number: "9",
                          avatarHeigt: 32.h,
                          avatarWidth: 32.w,
                          areaHeigt: 35.h,
                          areaWidth: 60.w,
                          // avatar1Padding: 20.w,
                          // avatar2Padding: 40.w,
                          // textPadding: 30.w,
                          textColors: MainColors.blueMoreTextColor,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
