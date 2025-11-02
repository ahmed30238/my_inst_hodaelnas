import 'dart:io';

import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MonthlyAutomaticTransactionRowWidget extends StatelessWidget {
  final void Function(bool)? onChanged;
  final bool value;
  const MonthlyAutomaticTransactionRowWidget({
    super.key,
    required this.onChanged,
    required this.value,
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
            value: value,
            applyCupertinoTheme: Platform.isIOS ? true : false,
            onChanged: onChanged,
            thumbColor: WidgetStatePropertyAll(MainColors.background),
            activeThumbColor: MainColors.success,
          ),
        ],
      ),
    );
  }
}
