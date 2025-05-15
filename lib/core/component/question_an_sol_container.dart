import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/image_conainer.dart';
import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/component/voice_message_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
//
class QuestionAndSolutionContainer extends StatelessWidget {
  final String mark;
  final String question;
  const QuestionAndSolutionContainer({
    super.key,
    required this.mark,
    required this.question,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      height: 435.h,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: MainColors.veryLightGrayFormField,
      ),
      child: Column(
        children: [
          16.ph,
          SizedBox(
            height: 29.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "نص التسليم",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                    color: MainColors.blueTextColor,
                  ),
                ),
                TextedContainer(
                  text: "10 : $mark",
                  radius: 16.r,
                  width: 85.w,
                  height: 29.h,
                ),
              ],
            ),
          ),
          // 12.ph,
          SizedBox(
            height: 44.h,
            child:  CustomTextFormField(
              hintText: question,
              enabled: false,
              disabledBorder: const UnderlineInputBorder(),
            ),
          ),
          16.ph,
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              "إجابة الطالب",
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.grayTextColors,
              ),
            ),
          ),
          8.ph,
          Row(
            children: List.generate(
              3,
              (index) => Padding(
                padding: EdgeInsets.symmetric(horizontal: index == 1 ? 6.w : 0),
                child: TextedContainer(
                  text: "المريخ",
                  containerColor: index == 1 ? null : MainColors.white,
                  textColor: index == 1 ? null : MainColors.blackText,
                  width: 109.w,
                  height: 44.h,
                ),
              ),
            ),
          ),
          16.ph,
          Row(
            children: [
              SvgPicture.asset(
                MyImages.copyDocument,
                colorFilter: const ColorFilter.mode(
                  MainColors.blueTextColor,
                  BlendMode.srcIn,
                ),
              ),
              8.pw,
              Text(
                "تقييم الاجابة",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 12,
                  color: MainColors.blackText,
                ),
              ),
            ],
          ),
          8.ph,
          SizedBox(
            height: 105.h,
            width: 375.w,
            child: ListView.separated(
              physics: const BouncingScrollPhysics(),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => ImageContainer(
                containerWidth: 104.h,
                containerHeight: 84.w,
                radius: 8.r,
              ),
              separatorBuilder: (context, index) => 8.pw,
              itemCount: 5,
            ),
          ),
          12.ph,
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              decoration: BoxDecoration(
                color: MainColors.lightGray,
                borderRadius: 12.cr,
              ),
              height: 40.h,
              child: const VoiceMessageWidget(
                backgroundColor: MainColors.transparentColor,
              ),
            ),
          ),
          10.ph,
          Text(
            "مستوي مقبول  مثال :هذا النص هو جزء من عملية تحسين تجربة المستخدم من خلال النص.",
            style: MainTextStyle.mediumTextStyle(
              fontSize: 12,
            ),
          ),
          9.ph,
        ],
      ),
    );
  }
}