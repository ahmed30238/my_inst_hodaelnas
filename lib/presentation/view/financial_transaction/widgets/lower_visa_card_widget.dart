import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
class LowerSideVisaCardWidget extends StatelessWidget {
  const LowerSideVisaCardWidget({
    super.key,
    required this.white,
  });

  final Color white;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 39.h,
      child: Row(
        children: [
          SvgPicture.asset(
            MyImages.connectionIcon,
          ),
          14.pw,
          SvgPicture.asset(
            MyImages.chip,
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              SizedBox(
                height: 14.h,
                child: Text(
                  "Mohamed Essam Elmeligy",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                    color: white,
                  ).copyWith(
                    fontFamily: "SF Pro Display",
                  ),
                ),
              ),
              8.ph,
              SizedBox(
                height: 17.h,
                child: Text(
                  "1234093373033839",
                  style: MainTextStyle.regularTextStyle(
                    fontSize: 14.3,
                    color: white,
                  ).copyWith(
                    fontFamily: "SF Pro Display",
                    locale: const Locale("en"),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}