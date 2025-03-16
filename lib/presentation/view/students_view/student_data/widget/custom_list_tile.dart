import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/layout/widgets/container_parent_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomListTile extends StatelessWidget {
  final String? icon;
  final String? title;
  final String? subTitle;
  final String? trailingText;
  final Color? iconContainerColor;
  final Widget? trailing;

  const CustomListTile({
    super.key,
    this.icon,
    this.subTitle,
    this.iconContainerColor,
    this.title,
    this.trailing,
    this.trailingText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24.w),
      child: Row(
        children: [
          IconsContainer(
            height: 40.h,
            width: 40.w,
            iconWidget: SvgPicture.asset(
              icon ?? "",
            ),
            containerColor: iconContainerColor ?? MainColors.lightblue,
          ),
          16.pw,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title ?? "",
                style: MainTextStyle.boldTextStyle(fontSize: 14),
              ),
              4.ph,
              Text(
                subTitle ?? "",
                style: MainTextStyle.mediumTextStyle(
                  fontSize: 12,
                  color: MainColors.grayTextColors,
                ),
              ),
            ],
          ),
          const Spacer(),
          trailing ??
              Text(
                trailingText ?? "",
                style: MainTextStyle.boldTextStyle(fontSize: 14),
              )
        ],
      ),
    );
  }
}
