import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class ReversedTexts extends StatelessWidget {
  const ReversedTexts({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: SizedBox(
        height: 45.h,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "جدول المحاضرات",
              style: MainTextStyle.boldTextStyle(fontSize: 14),
            ),
            Text(
              "عرض الكل",
              style: MainTextStyle.boldTextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}