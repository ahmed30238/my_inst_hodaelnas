import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends AppBar {
  final String mainTitle;
  final String leadingText;
  final VoidCallback? onLeadinTap;
  final IconData leadingIcon;
  final double? mainTitleFontSize;
  final double? leadingCustomWidth;
  final Widget? customLeading;
  final List<Widget>? customAction;
  final bool? isCenterTitle;

  CustomAppBar({
    required this.mainTitle,
    required this.leadingText,
    this.onLeadinTap,
    this.leadingCustomWidth,
    this.mainTitleFontSize,
    this.customLeading,
    this.customAction,
    required this.leadingIcon,
    this.isCenterTitle,
    super.key,
  }) : super(
    
          toolbarHeight: 40.h,
          leadingWidth: leadingCustomWidth ?? 100.w,
          backgroundColor: MainColors.white,
          centerTitle: isCenterTitle,
          title: Text(
            mainTitle,
            style: MainTextStyle.boldTextStyle(
              fontSize: mainTitleFontSize ?? 15,
            ),
          ),
          actions: customAction,
          leading: InkWell(
            onTap: onLeadinTap,
            child: customLeading ??
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        leadingIcon,
                        size: 15.r,
                      ),
                      2.pw,
                      Text(
                        leadingText,
                        style: MainTextStyle.boldTextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
          ),
        );
}
