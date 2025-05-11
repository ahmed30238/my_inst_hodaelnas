import 'package:eazifly/core/component/stars_widget.dart';
import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StudentEvaluation extends StatelessWidget {
  const StudentEvaluation({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      // crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        46.ph,
        Container(
          width: 299.h,
          height: 79.h,
          decoration: BoxDecoration(
            borderRadius: 12.cr,
            color: MainColors.lightblue,
            border: Border.all(
              color: MainColors.blueTextColor,
            ),
          ),
          child: StarsWidget(
            rating: 5,
            starSize: 40.r,
            onRatingUpdate: (dfdf) {},
          ).center(),
        ),
        20.ph,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              "سؤال",
              style: MainTextStyle.boldTextStyle(fontSize: 14),
            ),
          ),
        ),
        8.ph,
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          width: 311.h,
          height: 44.h,
          decoration: BoxDecoration(
            borderRadius: 12.cr,
            color: MainColors.veryLightGrayFormField,
            border: Border.all(
              color: MainColors.lightGray,
            ),
          ),
          child: Row(
            children: [
              TextedContainer(
                text: "اختيار1",
                height: 26.h,
                width: 68.w,
              ),
              TextedContainer(
                text: "اختيار1",
                height: 26.h,
                width: 68.w,
              ),
              const Spacer(),
              SvgPicture.asset(MyImages.arrowDown),
            ],
          ),
        )
      ],
    );
  }
}
