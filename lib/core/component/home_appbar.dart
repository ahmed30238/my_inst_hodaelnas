import 'package:eazifly/core/extensions/num_extentions.dart';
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
  final Function()? onTap;
  final Function()? onDrawerTap;
  final bool rightNoification;
  final List<Widget>? customactions;
  MainAppBar({
    super.key,
    this.customTitle,
    this.customLeading,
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
          title: Text(customTitle ?? ""),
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
                        ? const AppbarIconWidget()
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
                      fontSize: 25.69.sp,
                      color: const Color(0xff07070D)),
                ),
                9.pw,
                SvgPicture.asset(MyImages.appIcon),
                16.pw,
              ],
        );
}

class AppbarIconWidget extends StatelessWidget {
  final Widget? iconWidget;
  const AppbarIconWidget({
    super.key,
    this.iconWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}

// Badge(
                    //   position:
                    //       BadgePosition.topStart(start: -3.w, top: -0.h),
                    //   onTap: () {},
                    //   showBadge: true,
                    //   badgeStyle: const BadgeStyle(
                    //     borderSide: BorderSide(
                    //       color: Colors.green,
                    //     ),
                    //   ),
                    //   badgeAnimation: const BadgeAnimation.fade(
                    //     curve: Curves.easeOut,
                    //   ),
                    //   child: const Center(
                    //     child: Icon(
                    //       Icons.notification_add_outlined,
                    //     ),
                    //   ),
                    // ),