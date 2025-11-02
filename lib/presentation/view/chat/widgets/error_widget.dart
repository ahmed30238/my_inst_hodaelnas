import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';

class ErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorWidget({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 64, color: MainColors.error),
          16.ph,
          Text(
            message,
            textAlign: TextAlign.center,
            style: MainTextStyle.regularTextStyle(
              fontSize: 16,
              color: MainColors.error,
            ),
          ),
          16.ph,
          ElevatedButton(
            onPressed: onRetry,
            child: const Text("إعادة المحاولة"),
          ),
        ],
      ),
    );
  }
}

Widget buildErrorWidget(String message, VoidCallback onRetry) {
  return ErrorWidget(message: message, onRetry: onRetry);
}
