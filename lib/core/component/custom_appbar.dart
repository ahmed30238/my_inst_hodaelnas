import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomAppBar extends AppBar {
  final String mainTitle;
  final String? dmTitle;
  final String? dmImageUrl;
  final String leadingText;
  final VoidCallback? onLeadinTap;
  final IconData? leadingIcon;
  final double? mainTitleFontSize;
  final double? leadingCustomWidth;
  final Widget? customLeading;
  final List<Widget>? customAction;
  final bool? isCenterTitle;
  final Function()? onTitleTapped;
  final double? customElevation;
  final double? customTitleWidth;
  final bool? isDmView;

  // final PreferredSizeWidget? bottomAppBar;

  CustomAppBar({
    required this.mainTitle,
    required this.leadingText,
    this.onLeadinTap,
    this.leadingCustomWidth,
    this.mainTitleFontSize,
    this.dmTitle,
    this.dmImageUrl,
    this.customElevation,
    this.customLeading,
    this.isDmView = false,
    this.onTitleTapped,
    this.customAction,
    this.leadingIcon,
    this.customTitleWidth,
    this.isCenterTitle,
    // super.bottom,
    super.bottom,
    super.key,
  }) : super(
         // bottom: bottom,
         elevation: customElevation,
         toolbarHeight: 40.h,
         leadingWidth: leadingCustomWidth ?? 100.w,
         backgroundColor: MainColors.background,
         centerTitle: isCenterTitle,
         title: onTitleTapped != null
             ? Row(
                 // mainAxisAlignment: MainAxisAlignment.center,
                 children: !isDmView!
                     ? [
                         GestureDetector(
                           onTap: onTitleTapped,
                           child: Text(
                             mainTitle,
                             style: MainTextStyle.boldTextStyle(
                               fontSize: mainTitleFontSize ?? 15,
                             ),
                           ),
                         ),
                         SvgPicture.asset(
                           MyImages.arrowDown,
                           fit: BoxFit.scaleDown,
                         ),
                       ]
                     : [
                         AvatarImage(
                           height: 28.h,
                           width: 28.w,
                           shape: BoxShape.circle,
                           imageUrl: dmImageUrl,
                           name: dmTitle,
                         ),
                         8.pw,
                         Text(
                           dmTitle ?? "",
                           style: MainTextStyle.boldTextStyle(
                             fontSize: mainTitleFontSize ?? 15,
                           ),
                         ),
                       ],
               )
             : SizedBox(
                 width: customTitleWidth,
                 child: Text(
                   mainTitle,
                   overflow: TextOverflow.ellipsis,
                   style: MainTextStyle.boldTextStyle(
                     fontSize: mainTitleFontSize ?? 15,
                   ),
                 ),
               ),
         actions: customAction,
         leading: InkWell(
           onTap: onLeadinTap,
           child:
               customLeading ??
               Padding(
                 padding: EdgeInsets.symmetric(horizontal: 16.w),
                 child: Row(
                   crossAxisAlignment: CrossAxisAlignment.center,
                   children: [
                     Icon(leadingIcon ?? Icons.arrow_back_ios, size: 15.r),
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
