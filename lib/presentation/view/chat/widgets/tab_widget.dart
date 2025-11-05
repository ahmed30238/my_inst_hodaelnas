import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';

class TabWidget extends StatelessWidget {
  final String text;
  final bool isSelected;

  const TabWidget({super.key, required this.text, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: MainTextStyle.boldTextStyle(
        fontSize: 12,
        color: isSelected ? MainColors.primary : MainColors.onSurfaceSecondary,
      ),
    );
  }
}
