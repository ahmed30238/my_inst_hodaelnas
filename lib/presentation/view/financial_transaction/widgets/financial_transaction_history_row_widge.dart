import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/financial_transaction/widgets/transaction_amount_and_state_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
class FinancialTransactionHistoryRowWidget extends StatelessWidget {
  final String state;
  final VoidCallback? onTap;
  final String amount;
  final String day;
  const FinancialTransactionHistoryRowWidget({
    super.key,
    required this.state,
    this.onTap,
    required this.amount,
    required this.day,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        height: 86.h,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  MyImages.arrowRightItalic,
                ),
                Text(
                  "طلب",
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 12,
                    color: MainColors.onSurfaceSecondary,
                  ),
                ),
              ],
            ),
            12.pw,
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "إيزيفلاي",
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 14,
                    color: MainColors.onSecondary,
                  ),
                ),
                8.ph,
                Text(
                  day,
                  style: MainTextStyle.mediumTextStyle(
                    fontSize: 12,
                    color: MainColors.onSurfaceSecondary,
                  ),
                ),
              ],
            ),
            const Spacer(),
            TransactionAmountAndStateWidget(
              state: state,
              amount: amount,
            ),
          ],
        ).center(),
      ),
    );
  }
}