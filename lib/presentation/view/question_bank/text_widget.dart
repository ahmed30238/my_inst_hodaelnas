import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
class AnswerTextWidget extends StatelessWidget {
  const AnswerTextWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;
    return Text(
      lang.answer,
      style: MainTextStyle.boldTextStyle(
        fontSize: 12,
        color: MainColors.onSurfaceSecondary,
      ),
    );
  }
}