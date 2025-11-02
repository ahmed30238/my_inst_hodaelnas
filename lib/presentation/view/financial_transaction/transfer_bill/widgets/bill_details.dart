import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BillDetails extends StatelessWidget {
  final String text;
  final String price;
  final String discriminiation;
  const BillDetails({
    super.key,
    required this.text,
    required this.price,
    required this.discriminiation,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      height: 24.h,
      width: 327.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: MainTextStyle.mediumTextStyle(
              fontSize: 12,
              color: MainColors.secondary,
            ),
          ),
          Text(
            "$price   $discriminiation",
            style: MainTextStyle.mediumTextStyle(
              fontSize: 14,
              color: MainColors.secondary,
            ),
          ),
        ],
      ),
    );
  }
}
