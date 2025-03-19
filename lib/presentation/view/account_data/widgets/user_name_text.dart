import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
class UserNameText extends StatelessWidget {
  const UserNameText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Text(
        "Ahmed Salama",
        style: MainTextStyle.boldTextStyle(
          fontSize: 16,
          color: MainColors.blackText,
        ),
      ),
    );
  }
}