import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/enums/transaction_states.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class TransactionWidget extends StatelessWidget {
  final TransactionState state;
  const TransactionWidget({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    switch (state) {
      case TransactionState.underreview:
        return TextedContainer(
          text: "جاري المراجعة",
          radius: 55.r,
          width: 102.w,
          fontSize: 12,
        );
      case TransactionState.succeeded:
        return TextedContainer(
          text: "نجح",
          radius: 55.r,
          width: 60.w,
          containerColor: MainColors.lightgreenTeal,
          height: 26.h,
          textColor: MainColors.greenTeal,
          fontSize: 12,
        );
      case TransactionState.failed:
        return TextedContainer(
          text: "فشل",
          radius: 55.r,
          width: 60.w,
          fontSize: 12,
          containerColor: MainColors.lightRed,
          height: 26.h,
          textColor: MainColors.red,
        );
      default:
        return const Text("Error");
    }
  }
}