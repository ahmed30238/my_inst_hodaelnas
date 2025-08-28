import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RowButtons extends StatelessWidget {
  const RowButtons({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;

    return Row(
      children: [
        16.pw,
        Expanded(
          child: CustomElevatedButton(
            height: 48.h,
            text: lang.reEnterLecture,
            textSize: 15,
            onPressed: () => Navigator.pushNamed(
              context,
              RoutePaths.joinedLectureScreen,
            ),
            color: MainColors.tertiary,
            radius: 16.r,
          ),
        ),
        16.pw,
        Expanded(
          child: CustomElevatedButton(
            text: lang.endLectureButton,
            textSize: 16,
            textColor: MainColors.primary,
            borderColor: MainColors.primary,
            onPressed: () => Navigator.pushNamed(
              context,
              RoutePaths.lectureView,
              arguments: 1,
            ),
            color: MainColors.background,
            radius: 16.r,
          ),
        ),
        16.pw,
      ],
    );
  }
}