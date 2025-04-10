import 'package:eazifly/core/component/image_conainer.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class NestedAvatarWithText extends StatelessWidget {
  const NestedAvatarWithText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          height: 44.h,
          width: 164.w,
          child: Stack(
            alignment: Alignment.centerRight,
            children: List.generate(
              5,
              (index) => Positioned(
                right: 30.w * index.toDouble(),
                child: ImageContainer(
                  containerHeight: 44.h,
                  borderColor: MainColors.white,
                  borderWidth: 1.w,
                  image: "https://hossam.mallahsoft.com/storage/client/instructor/1742280038.png",
                  containerWidth: 44.w,
                  radius: 12.r,
                ),
              ),
            ),
          ),
        ),
        5.pw,
        Text(
          "9+",
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: MainColors.blueMoreTextColor,
          ),
        ),
      ],
    );
  }
}
