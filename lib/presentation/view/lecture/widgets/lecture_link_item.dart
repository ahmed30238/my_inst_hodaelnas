import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LectureLink extends StatelessWidget {
  final MainAxisAlignment? linkAlignment;
  final double? width;
  final String? state;
  final String? url;
  const LectureLink({
    super.key,
    this.width,
    this.linkAlignment,
    this.state,
    this.url,
  });

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;
    return Container(
      width: width ?? 127.w,
      height: 80.h,
      decoration: BoxDecoration(
          color: MainColors.inputFill,
          borderRadius: BorderRadius.circular(12.r)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          12.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.r),
            child: Text(
              lang.link,
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.onSurfaceSecondary,
              ),
            ),
          ),
          8.ph,
          Row(
            mainAxisAlignment: linkAlignment ?? MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                MyImages.zoomIcon,
                height: 20.h,
                width: 20.w,
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  state == "finished"
                      ? MainColors.onSurfaceSecondary
                      : MainColors.primary,
                  BlendMode.srcIn,
                ),
              ),
              4.pw,
              InkWell(
                onTap: url != null
                    ? () {
                        if (state == "started") {
                          openUrl(url!);
                        } else {
                          delightfulToast(message: lang.lectureNotStarted, context: context);
                        }
                      }
                    : () {},
                child: Text(
                  lang.viaZoomApp,
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 14,
                    color: state == "finished"
                        ? MainColors.onSurfaceSecondary
                        : MainColors.primary,
                  ).copyWith(
                    decoration: TextDecoration.underline,
                    decorationColor: state == "finished"
                        ? MainColors.onSurfaceSecondary
                        : MainColors.primary,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
