import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class NoDataAnimatedImageWidget extends StatelessWidget {
  final double? height;
  final double? width;
  final String message;
  const NoDataAnimatedImageWidget({
    super.key,
    required this.message,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        LottieBuilder.asset(
          height: height ?? 300.h,
          width: width ?? 300.w,
          CustomAnimation.noData,
        ),
        Text(
          message,
          style: MainTextStyle.boldTextStyle(
            fontSize: 16,
          ).copyWith(color: Colors.grey),
        ),
      ],
    );
  }
}
