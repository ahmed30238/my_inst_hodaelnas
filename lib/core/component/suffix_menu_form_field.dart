import 'package:eazifly/core/images/my_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SuffixMenuFormField extends StatelessWidget {
  final VoidCallback? onTap;

  const SuffixMenuFormField({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: SvgPicture.asset(fit: BoxFit.scaleDown, MyImages.formFieldMenu),
      ),
    );
  }
}
