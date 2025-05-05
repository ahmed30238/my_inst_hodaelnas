
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCheckbox extends StatelessWidget {
  final bool value;
  final void Function(bool?) onChanged;
  const CustomCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Checkbox.adaptive(
      side: BorderSide(
        strokeAlign: 3.w,
        width: 1.w,
      ),
      visualDensity: const VisualDensity(
        horizontal: -4,
        vertical: -4,
      ),
      value: value,
      shape: RoundedRectangleBorder(
        borderRadius: 5.cr,
        side: BorderSide(
          width: 1.w,
          strokeAlign: 1.w,
        ),
      ),
      onChanged: onChanged,
      activeColor: MainColors.blueTextColor,
    );
  }
}
