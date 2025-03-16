import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LectureDetailsContainerUpperSide extends StatelessWidget {
  final bool? isNextLect;

  const LectureDetailsContainerUpperSide({
    super.key,
    this.isNextLect = false,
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
              width: !isNextLect! ? 72.w : 140.w,
              child: Text(
                !isNextLect! ? "إسم المحاضرة" : " إسم المحاضرة القادمة",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                ),
              ),
            ),
            19.pw,
            !isNextLect!
                ? Container(
                    color: MainColors.lightRed,
                    width: 89.w,
                    height: 20.h,
                    child: const Center(
                      child: FittedBox(child: Text("waveForm")),
                    ),
                  )
                : const SizedBox(),
            const Spacer(),
            !isNextLect!
                ? Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    child: CustomMaterialButton(
                      text: "أعادة دخول",
                      onPressed: () {},
                      width: 89.w,
                      height: 32.h,
                      color: MainColors.lightRed,
                      radius: 32.r,
                      textSize: 12,
                      textColor: MainColors.red,
                    ),
                  )
                : Container(
                    width: 120.w,
                    height: 32.h,
                    decoration: BoxDecoration(
                        color: MainColors.lightblue,
                        borderRadius: BorderRadius.circular(20.r)),
                    child: Center(
                      child: Text.rich(
                        TextSpan(children: [
                          TextSpan(
                            text: "14 ساعة",
                            style: MainTextStyle.boldTextStyle(
                              fontSize: 12,
                              color: MainColors.blueTextColor,
                            ),
                          ),
                          TextSpan(
                            text: "  :  ",
                            style: MainTextStyle.boldTextStyle(
                              fontSize: 12,
                            ),
                          ),
                          TextSpan(
                            text: "2 يوم",
                            style: MainTextStyle.boldTextStyle(
                              fontSize: 12,
                              color: MainColors.blueTextColor,
                            ),
                          ),
                        ]),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
