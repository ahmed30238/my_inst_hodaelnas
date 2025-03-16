import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TimesItem extends StatelessWidget {
  const TimesItem({
    super.key,
    required this.icon,
    required this.text,
    this.centerItemPadding,
    this.isNextLect = false,
  });

  final String icon;
  final String text;
  final double? centerItemPadding;
  final bool? isNextLect;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: centerItemPadding ?? 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            icon,
            height: 16.h,
            width: 16.w,
            colorFilter: const ColorFilter.mode(
              MainColors.blueTextColor,
              BlendMode.srcIn,
            ),
          ),
          4.pw,
          Text(
            text,
            style: MainTextStyle.boldTextStyle(
              fontSize: 12,
            ),
          )
        ],
      ),
    );
  }
}