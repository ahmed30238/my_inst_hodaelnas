import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';

class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.chat_outlined,
            size: 64,
            color: MainColors.onSurfaceSecondary,
          ),
          16.ph,
          Text(
            "لا توجد محادثات حالياً",
            textAlign: TextAlign.center,
            style: MainTextStyle.regularTextStyle(
              fontSize: 16,
              color: MainColors.onSurfaceSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
