import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/text_delivery_content_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeliveryContainerContentWidget extends StatelessWidget {
  final String studentName;
  final String titleText;
  final String status;

  const DeliveryContainerContentWidget({
    super.key,
    required this.titleText,
    required this.studentName,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        children: [
          16.ph,
          TestAndDeliveryContentTitleLine(status: status, titleText: titleText),
          12.ph,
          SizedBox(
            height: 60.h,
            width: 165.5.w,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  lang.students,
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 12,
                    color: MainColors.onSurfaceSecondary,
                  ),
                ),
                8.ph,
                SizedBox(
                  // width: 85.w,
                  height: 32.h,
                  child: Center(
                    child: Text(
                      studentName,
                      style: MainTextStyle.boldTextStyle(fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
