import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';

class CustomRichText extends StatelessWidget {
  const CustomRichText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: "الملاحظات:",
            style: MainTextStyle.mediumTextStyle(
              fontSize: 12,
              color: MainColors.grayTextColors,
            ),
          ),
          TextSpan(
            text: " اجابات جيدة ولكن هناك بعض الاخطاء في السؤال 3",
            style: MainTextStyle.mediumTextStyle(
              fontSize: 11,
              color: MainColors.blackText,
            ),
          ),
        ],
      ),
    );
  }
}