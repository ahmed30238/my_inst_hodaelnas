import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AssignmentStatus extends StatelessWidget {
  final String status;
  const AssignmentStatus({
    super.key,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;
    return Container(
      width: status == "corrected" ? 82.w : 59.w,
      height: 26.h,
      decoration: BoxDecoration(
        color: status == "corrected"
            ? MainColors.onSuccess
            : MainColors.onError,
        borderRadius: 55.cr,
      ),
      child: Text(
        status == "corrected" ? lang.reviewed : lang.newWord,
        style: MainTextStyle.boldTextStyle(
          color: status == "corrected" ? MainColors.success : MainColors.error,
          fontSize: 14,
        ),
      ).center(),
    );
  }
}
