import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TestAndDeliveryContentTitleLine extends StatelessWidget {
  final String titleText;
  const TestAndDeliveryContentTitleLine({
    super.key,
    required this.titleText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            titleText,
            overflow: TextOverflow.ellipsis,
            style: MainTextStyle.boldTextStyle(fontSize: 14),
          ),
        ),
        Container(
          width: 59.w,
          height: 26.h,
          decoration: BoxDecoration(
            color: MainColors.lightRed,
            borderRadius: 55.cr,
          ),
          child: Text(
            "جديد",
            style: MainTextStyle.boldTextStyle(
              color: MainColors.red,
              fontSize: 14,
            ),
          ).center(),
        )
      ],
    );
  }
}
