import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomLectureAppbarTitle extends StatelessWidget {
  const CustomLectureAppbarTitle({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          MyImages.recordOn,
        ),
        4.pw,
        TextedContainer(
          text: lang.live,
          containerColor: MainColors.onError,
          width: 63.w,
          height: 24.h,
          radius: 4.r,
          textColor: MainColors.background,
        ),
        15.pw,
      ],
    );
  }
}