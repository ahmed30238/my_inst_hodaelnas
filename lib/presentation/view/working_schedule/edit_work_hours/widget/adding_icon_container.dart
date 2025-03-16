import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class AddingIconContainer extends StatelessWidget {
  final VoidCallback onTap;
  const AddingIconContainer({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 20.h,
      width: 20.w,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: MainColors.blueTextColor,
          width: 1.5.w,
        ),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        iconSize: 15.r,
        color: MainColors.blueTextColor,
        onPressed: onTap,
        icon: const Icon(
          Icons.add,
        ),
      ),
    );
  }
}