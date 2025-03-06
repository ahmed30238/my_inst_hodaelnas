import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';

class AdaptiveCheckBox extends StatelessWidget {
  final bool value;
  final Function(bool?)? onChanged;
  const AdaptiveCheckBox({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Checkbox.adaptive(
      activeColor: MainColors.blueTextColor,
      visualDensity: const VisualDensity(horizontal: -4),

      side: const BorderSide(
        width: 1,
        color: MainColors.checkBoxBorderGray
      ),
      value: value,
      onChanged: onChanged,
    );
  }
}
