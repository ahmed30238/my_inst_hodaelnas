import 'package:eazifly/core/component/nested_avatar_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/text_delivery_content_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TestContainerContentWidget extends StatelessWidget {
  final String status;
  final String titleText;
  const TestContainerContentWidget({
    super.key,
    required this.titleText,
    required this.status,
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
            status: status,
          ),
          16.ph,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              2,
              (index) => Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "الطلاب المسجلة ( 12 طالب )",
                    style: MainTextStyle.mediumTextStyle(
                      fontSize: 12,
                      color: MainColors.grayTextColors,
                    ),
                  ),
                  4.ph,
                  Center(
                    child: NestedAvatarContainer(
                      number: "9",
                      avatarHeigt: 32.h,
                      image: "",
                      avatarWidth: 32.w,
                      areaHeigt: 35.h,
                      areaWidth: 60.w,
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
