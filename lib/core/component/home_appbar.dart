import 'package:badges/badges.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/layout/widgets/container_parent_item.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class MainAppBar extends AppBar {
  final String? customTitle;
  final String? leadingTitle;
  final Widget? customLeading;
  final bool? isCentered;
  final double? leadingCustomWidth;
  final double? appTitlesize;
  final double? appIconWidth;
  final double? appIconHeight;
  final Widget? titleWidget;
  final Function()? onTap;
  final Function()? onNotificationTap;
  final Function()? onDrawerTap;
  final bool rightNoification;
  final bool showBadge;
  final List<Widget>? customactions;
  MainAppBar({
    super.key,
    this.customTitle,
    this.showBadge = false,
    this.customLeading,
    this.titleWidget,
    this.appIconWidth,
    this.appIconHeight,
    this.onNotificationTap,
    this.appTitlesize,
    this.leadingTitle,
    required this.rightNoification,
    this.isCentered,
    this.leadingCustomWidth,
    this.onDrawerTap,
    this.customactions,
    this.onTap,
  }) : super(
          automaticallyImplyLeading: false,
          backgroundColor: const Color(0xffFFFFFF),
          leadingWidth: leadingCustomWidth ?? 250.w,
          centerTitle: isCentered ?? false,
          title: titleWidget ?? Text(customTitle ?? ""),
          leading: InkWell(
            onTap: onTap,
            child: customLeading ??
                Row(
                  children: [
                    16.pw,
                    IconsContainer(
                      iconWidget: Builder(
                        builder: (context) {
                          return IconButton(
                            onPressed: onDrawerTap ??
                                () {
                                  Scaffold.of(context).openDrawer();
                                },
                            icon: SvgPicture.asset(MyImages.menu),
                          );
                        },
                      ),
                    ),
                    16.pw,
                    rightNoification
                        ? CustomNotificationIcon(
                            showBadge: showBadge,
                            onTap: onNotificationTap,
                          )
                        : Text(
                            leadingTitle ?? "",
                            style: MainTextStyle.boldTextStyle(fontSize: 18),
                          ),
                  ],
                ),
          ),
          actions: customactions ??
              [
                Text(
                  "Eazifly",
                  style: GoogleFonts.plusJakartaSans().copyWith(
                      fontWeight: FontWeight.w700,
                      fontSize: appTitlesize ?? 25.69.sp,
                      color: const Color(0xff07070D)),
                ),
                9.pw,
                SvgPicture.asset(
                  MyImages.appIcon,
                  fit: BoxFit.scaleDown,
                  width: appIconWidth ?? 30.w,
                  height: appIconHeight ?? 30.h,
                ),
                16.pw,
              ],
        );
}

class AppbarIconWidget extends StatelessWidget {
  final Widget? iconWidget;
  final VoidCallback? onTap;
  const AppbarIconWidget({
    super.key,
    this.iconWidget,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.w,
        height: 40.h,
        decoration: BoxDecoration(
          color: MainColors.veryLightGrayFormField,
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: iconWidget ??
            SvgPicture.asset(
              MyImages.notification,
              fit: BoxFit.scaleDown,
            ),
      ),
    );
  }
}

class CustomNotificationIcon extends StatelessWidget {
  final VoidCallback? onTap;
  final bool showBadge;
  const CustomNotificationIcon({
    super.key,
    required this.showBadge,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.w,
        height: 40.h,
        decoration: BoxDecoration(
          color: MainColors.veryLightGrayFormField,
          borderRadius: BorderRadius.circular(15.r),
        ),
        child: Badge(
          badgeContent: Container(
            width: 5.w,
            height: 5.h,
            decoration: BoxDecoration(
              color: MainColors.red,
              borderRadius: BorderRadius.circular(4.r),
            ),
          ),
          position: BadgePosition.topStart(
            start: 10.w,
            top: 10.h,
          ),
          onTap: () {},
          showBadge: showBadge,
          badgeStyle: const BadgeStyle(
            padding: EdgeInsets.zero,
            borderSide: BorderSide(
              color: MainColors.transparentColor,
            ),
          ),
          badgeAnimation: const BadgeAnimation.fade(
            curve: Curves.easeOut,
          ),
          child: const Icon(
            Icons.notifications,
            color: MainColors.grayTextColors,
          ).center(),
        ),
      ),
    );
  }
}
