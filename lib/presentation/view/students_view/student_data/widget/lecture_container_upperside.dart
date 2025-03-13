import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LectureDetailsContainerUpperSide extends StatelessWidget {
  const LectureDetailsContainerUpperSide({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: SizedBox(
        height: 50.h,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          // mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            SvgPicture.asset(
              height: 24.h,
              width: 24.w,
              fit: BoxFit.scaleDown,
              MyImages.sandGlass,
            ),
            8.pw,
            SizedBox(
              width: 72.w,
              child: Text(
                "إسم المحاضرة",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                ),
              ),
            ),
            19.pw,
            Container(
              color: MainColors.lightRed,
              width: 89.w,
              height: 20.h,
              child: const Center(
                child: FittedBox(child: Text("waveForm")),
              ),
            ),
            const Spacer(),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: CustomMateralButton(
                text: "أعادة دخول",
                onPressed: () {},
                width: 89.w,
                height: 32.h,
                color: MainColors.lightRed,
                radius: 32.r,
                textSize: 12,
                textColor: MainColors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
