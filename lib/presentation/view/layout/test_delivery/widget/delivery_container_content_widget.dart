import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/layout/test_delivery/widget/text_delivery_content_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DeliveryContainerContentWidget extends StatelessWidget {
  final String studentName;
  final String titleText;
  // final String numberofStudents;
  final String status;
  const DeliveryContainerContentWidget({
    super.key,
    // required this.numberOfQuestion,
    required this.titleText,
    required this.studentName,
    required this.status,
    // required this.numberofStudents,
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
                    child: Text(
                      studentName,
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 14,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
