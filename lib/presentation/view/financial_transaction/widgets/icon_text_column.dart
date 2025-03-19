import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/layout/widgets/container_parent_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
class IconTextColumn extends StatelessWidget {
  final String icon;
  final String text;
  final double? width;
  final double? height;
  const IconTextColumn({
    super.key,
    required this.icon,
    required this.text,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconsContainer(
          width: width ?? 48.w,
          height: height ?? 48.h,
          iconWidget: SvgPicture.asset(
            icon,
            fit: BoxFit.scaleDown,
          ),
        ),
        8.ph,
        Text(
          text,
          style: MainTextStyle.boldTextStyle(
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}