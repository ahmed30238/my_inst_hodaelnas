import 'package:eazifly/core/component/nested_avatar_container.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/text_delivery_content_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TestContainerContentWidget extends StatelessWidget {
  final String status;
  final String titleText;
  final String studentCount;
  final String finishedStudentCount;
  final List<String> studentImages;
  final List<String> finishedStudentImages;

  const TestContainerContentWidget({
    super.key,
    required this.titleText,
    required this.status,
    required this.studentCount,
    required this.finishedStudentCount,
    required this.studentImages,
    required this.finishedStudentImages,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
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
          if (int.tryParse(studentCount)! > 0)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "${lang.registeredStudent} ( $studentCount ${lang.students} )",
                      style: MainTextStyle.mediumTextStyle(
                        fontSize: 12,
                        color: MainColors.onSurfaceSecondary,
                      ),
                    ),
                    4.ph,
                    Center(
                      child: NestedAvatarContainer(
                        number: studentCount,
                        avatarHeigt: 32.h,
                        image: studentImages,
                        avatarWidth: 32.w,
                        areaHeigt: 35.h,
                        areaWidth: 60.w,
                      ),
                    )
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "${lang.completedStudent} ( $finishedStudentCount ${lang.students} )",
                      style: MainTextStyle.mediumTextStyle(
                        fontSize: 12,
                        color: MainColors.onSurfaceSecondary,
                      ),
                    ),
                    4.ph,
                    Center(
                      child: NestedAvatarContainer(
                        number: finishedStudentCount,
                        avatarHeigt: 32.h,
                        image: finishedStudentImages,
                        avatarWidth: 32.w,
                        areaHeigt: 35.h,
                        areaWidth: 60.w,
                      ),
                    )
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }
}
