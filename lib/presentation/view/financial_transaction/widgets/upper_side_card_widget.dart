import 'dart:ui';

import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

class UpperSideCardWidget extends StatelessWidget {
  const UpperSideCardWidget({
    super.key,
    required this.white,
  });

  final Color white;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 43.h,
      child: Row(
        children: [
          SvgPicture.asset(
            MyImages.bankLogo,
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "Current Balance",
                style: GoogleFonts.mPlusRounded1c().copyWith(
                  fontFamily: "SF Pro Display",
                  color: MainColors.background,
                  fontWeight: FontWeight.w600,
                ),
              ),
              3.ph,
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "EGP",
                    style: MainTextStyle.mediumTextStyle(
                      fontSize: 12,
                      color: white,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    child: ImageFiltered(
                      enabled: true,
                      imageFilter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                      child: Text(
                        "4534",
                        style: MainTextStyle.mediumTextStyle(
                          fontSize: 12,
                          color: white,
                        ),
                      ),
                    ),
                  ),
                  SvgPicture.asset(
                    MyImages.eye,
                  ),
                ],
              )
            ],
          )
        ],
      ),
    );
  }
}
