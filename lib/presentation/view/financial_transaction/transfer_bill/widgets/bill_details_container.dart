import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'bill_details.dart';
import 'dummy_data.dart';
class BillDetailsContainer extends StatelessWidget {
  const BillDetailsContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      height: 245.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: MainColors.inputFill,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 74.w,
            child: Text(
              "إسم البرنامج",
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.onSurfaceSecondary,
              ),
            ).center(),
          ),
          4.ph,
          Text(
            "الرياضيات للصف السادس الإبتدائي",
            style: MainTextStyle.boldTextStyle(
              fontSize: 14,
              color: MainColors.onSecondary,
            ),
          ),
          8.ph,
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => BillDetails(
              text: billDetailsModelList[index].text,
              discriminiation: billDetailsModelList[index].discrimination,
              price: billDetailsModelList[index].price,
            ),
            separatorBuilder: (context, index) => 12.ph,
            itemCount: 4,
          ),
          12.ph,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            height: 24.h,
            width: 343.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "الإجمالي بعد الخصومات",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                    color: MainColors.onSecondary,
                  ),
                ),
                Text(
                  "6800   ج.م",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 14,
                    color: MainColors.onSecondary,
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