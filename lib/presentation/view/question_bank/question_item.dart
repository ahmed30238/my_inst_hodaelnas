import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class QuestionTitleItem extends StatelessWidget {
  final int? questionNumber;
  final String text1Btn;
  final String text2Btn;
  final double btnWidth1;
  final double btnWidth2;
  final bool withOutBtn;

  const QuestionTitleItem({
    required this.text1Btn,
    required this.text2Btn,
    this.questionNumber,
    required this.btnWidth1,
    required this.btnWidth2,
    this.withOutBtn = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          MyImages.note,
          colorFilter: ColorFilter.mode(
            MainColors.blueTextColor,
            BlendMode.srcIn,
          ),
        ),
        8.pw,
        Text(
          "السؤال$questionNumber",
          style: MainTextStyle.boldTextStyle(
            color: MainColors.blueTextColor,
            fontSize: 12,
          ),
        ),
        const Spacer(),
        !withOutBtn
            ? CustomMaterialButton(
                onPressed: () {},
                text: text1Btn,
                width: btnWidth1,
                height: 28.h,
              )
            : 0.pw,
        8.pw,
        !withOutBtn
            ? CustomMaterialButton(
                onPressed: () {},
                text: text2Btn,
                width: btnWidth2,
              )
            : 0.pw,
      ],
    );
  }
}
