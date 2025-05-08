import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ArrowsForwardAndBackward extends StatelessWidget {
  final VoidCallback nextTap;
  final VoidCallback prevTap;
  const ArrowsForwardAndBackward({
    super.key,
    required this.nextTap,
    required this.prevTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          height: 28.h,
          width: 44.w,
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: prevTap,
            icon: const Icon(
              Icons.arrow_back_ios_sharp,
              color: MainColors.blueMoreTextColor,
            ),
          ),
        ),
        8.pw,
        SizedBox(
          height: 28.h,
          width: 44.w,
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: nextTap,
            icon: const Icon(
              Icons.arrow_forward_ios_sharp,
              color: MainColors.blueMoreTextColor,
            ),
          ),
        ),
      ],
    );
  }
}