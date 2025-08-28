import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/extensions/context.dart';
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
  final String? secondTitle;
  final String? secondSubTitle;
  final String? subTitle;
  final String? trailingText;
  final Color? iconContainerColor;
  final Widget? trailing;
  final bool isDoubleText;
  final bool isDoubleSubTitle;
  final bool isFavourite;
  final VoidCallback? onTap;

  const CustomListTile({
    super.key,
    this.icon,
    this.subTitle,
    this.iconContainerColor,
    this.secondSubTitle,
    this.title,
    this.secondTitle,
    this.trailing,
    this.trailingText,
    this.isFavourite = false,
    this.isDoubleText = false,
    this.isDoubleSubTitle = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!; // إضافة متغير lang
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Row(
          children: [
            IconsContainer(
              height: 40.h,
              width: 40.w,
              iconWidget: SvgPicture.asset(
                icon ?? "",
              ),
              containerColor: iconContainerColor ?? MainColors.surface,
            ),
            16.pw,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title ?? "",
                      style: MainTextStyle.boldTextStyle(fontSize: 14),
                    ),
                    8.pw,
                    if (isDoubleText)
                      Text(
                        secondTitle ?? "",
                        style: MainTextStyle.boldTextStyle(fontSize: 14),
                      ),
                    if (isFavourite)
                      TextedContainer(
                        text: lang.favorite, // استخدام المتغير lang
                        width: 46.w,
                      )
                  ],
                ),
                4.ph,
                Row(
                  children: [
                    Text(
                      subTitle ?? "",
                      style: MainTextStyle.mediumTextStyle(
                        fontSize: 12,
                        color: MainColors.onSurfaceSecondary,
                      ),
                    ),
                    8.pw,
                    if (isDoubleSubTitle)
                      Text(
                        secondSubTitle ?? "",
                        style: MainTextStyle.mediumTextStyle(
                          fontSize: 12,
                          color: MainColors.onSurfaceSecondary,
                        ),
                      ),
                  ],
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
      ),
    );
  }
}