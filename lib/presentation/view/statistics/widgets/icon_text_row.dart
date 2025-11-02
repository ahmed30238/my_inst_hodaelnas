import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class IconTextRow extends StatelessWidget {
  final String icon;
  final String text;
  final TextStyle? textStyle;
  final Color? iconColor;
  final bool? isMoney;
  const IconTextRow({
    super.key,
    required this.icon,
    required this.text,
    this.iconColor,
    this.isMoney = false,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          icon,
          width: 24.w,
          height: 24.h,
          fit: BoxFit.scaleDown,
          colorFilter: ColorFilter.mode(
            iconColor ?? MainColors.secondaryDark,
            BlendMode.srcIn,
          ),
        ),
        2.pw,
        Text(
          text,
          style:
              textStyle ??
              MainTextStyle.mediumTextStyle(
                fontSize: 12,
                color: MainColors.borderPrimary,
              ),
        ),
        const Spacer(),
        isMoney!
            ? Text(
                "ج.م",
                style: MainTextStyle.mediumTextStyle(
                  fontSize: 12,
                  color: MainColors.borderPrimary,
                ),
              )
            : 0.pw,
      ],
    );
  }
}
