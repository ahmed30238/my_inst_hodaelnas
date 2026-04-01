import 'package:badges/badges.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
    elevation: 0,
    leadingWidth: leadingCustomWidth ?? 250.w,
    centerTitle: isCentered ?? false,
    title: titleWidget ?? Text(customTitle ?? ""),

    // ── Right side: Logo icon + App name (same as before, untouched) ──────
    leading: InkWell(
      onTap: onTap,
      child:
      customLeading ??
          Row(
            children: [
              16.pw,
              // App logo (unchanged)
              Image.asset(
                MyImages.appLogo,
                fit: BoxFit.scaleDown,
                width: 32.w,
                height: 32.h,
              ),
              10.pw,
              // App name (unchanged)
              rightNoification
                  ? Text(
                "هدى للناس",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 17,
                  color: const Color(0xFF111827),
                  plusJakartaSans: true,
                ),
              )
                  : Text(
                leadingTitle ?? "",
                style: MainTextStyle.boldTextStyle(fontSize: 18),
              ),
            ],
          ),
    ),

    // ── Left side: notification bell + menu/hamburger ────────────────────
    actions:
    customactions ??
        [
          // Notification button
          rightNoification
              ? CustomNotificationIcon(
            showBadge: showBadge,
            onTap: onNotificationTap,
          )
              : const SizedBox.shrink(),

          10.pw,

          // Menu / hamburger button
          Builder(
            builder: (context) => _AppBarCircleButton(
              onTap:
              onDrawerTap ?? () => Scaffold.of(context).openDrawer(),
              child: SvgPicture.asset(MyImages.menu, fit: BoxFit.scaleDown),
            ),
          ),

          16.pw,
        ],
  );
}

// ── Circular button used for notification & menu ──────────────────────────────
class _AppBarCircleButton extends StatelessWidget {
  const _AppBarCircleButton({required this.child, this.onTap});
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.w,
        height: 40.h,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Center(child: child),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Unchanged widgets below — kept exactly as they were
// ─────────────────────────────────────────────────────────────────────────────

class AppbarIconWidget extends StatelessWidget {
  final Widget? iconWidget;
  final VoidCallback? onTap;

  const AppbarIconWidget({super.key, this.iconWidget, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40.w,
        height: 40.h,
        decoration: BoxDecoration(
          color: MainColors.inputFill,
          borderRadius: BorderRadius.circular(15.r),
        ),
        child:
        iconWidget ??
            SvgPicture.asset(MyImages.notification, fit: BoxFit.scaleDown),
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
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.07),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Badge(
          badgeContent: Container(
            width: 5.w,
            height: 5.h,
            decoration: BoxDecoration(
              color: MainColors.onError,
              borderRadius: BorderRadius.circular(4.r),
            ),
          ),
          position: BadgePosition.topStart(start: 10.w, top: 10.h),
          onTap: () {},
          showBadge: showBadge,
          badgeStyle: BadgeStyle(
            padding: EdgeInsets.zero,
            borderSide: BorderSide(color: MainColors.transparent),
          ),
          badgeAnimation: const BadgeAnimation.fade(curve: Curves.easeOut),
          child: Icon(
            Icons.notifications,
            color: MainColors.onSurfaceSecondary,
          ).center(),
        ),
      ),
    );
  }
}