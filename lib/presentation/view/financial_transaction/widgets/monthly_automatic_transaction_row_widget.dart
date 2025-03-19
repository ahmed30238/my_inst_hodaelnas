import 'dart:io';

import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class MonthlyAutomaticTransactionRowWidget extends StatelessWidget {
  const MonthlyAutomaticTransactionRowWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Text(
            "تحويل شهري تلقائي",
            style: MainTextStyle.boldTextStyle(fontSize: 14),
          ),
          const Spacer(),
          Switch.adaptive(
            value: true,
            applyCupertinoTheme: Platform.isIOS ? true : false,
            onChanged: (value) {},
            thumbColor: const WidgetStatePropertyAll(MainColors.white),
            activeColor: MainColors.greenTeal,
          ),
        ],
      ),
    );
  }
}