import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AdaptiveCheckBox extends StatelessWidget {
  final bool value;
  final Function(bool?)? onChanged;
  final OutlinedBorder? shape;
  final Color? color;
  final double? width;

  const AdaptiveCheckBox({
    super.key,
    required this.value,
    required this.onChanged,
    this.shape,
    this.color,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Checkbox.adaptive(
      shape: shape,
      activeColor: MainColors.primary,
      visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
      side: BorderSide(width: width ?? 2.w, color: color ?? MainColors.primary),
      value: value,
      onChanged: onChanged,
    );
  }
}
