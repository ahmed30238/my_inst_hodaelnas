import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReportItem extends StatelessWidget {
  final String title;
  final String description;
  final String date;
  final VoidCallback onTap;
  const ReportItem({
    super.key,
    required this.onTap,
    required this.title,
    required this.description,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: MainTextStyle.boldTextStyle(fontSize: 14),
                ),
                Text(
                  date,
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 11,
                    color: MainColors.grayTextColors,
                  ),
                ),
              ],
            ),
            4.ph,
            Text(
              description,
              style: MainTextStyle.mediumTextStyle(
                fontSize: 11,
                color: MainColors.grayTextColors,
              ),
            ),
            4.ph,
            Text(
              description,
              style: MainTextStyle.mediumTextStyle(
                fontSize: 11,
                color: MainColors.grayTextColors,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
