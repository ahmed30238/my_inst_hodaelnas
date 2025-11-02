import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/financial_transaction/widgets/transaction_state_btn_widget.dart';
import 'package:flutter/material.dart';

class TransactionAmountAndStateWidget extends StatelessWidget {
  final String amount;
  final String state;
  const TransactionAmountAndStateWidget({
    super.key,
    required this.state,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          "$amount ج.م",
          style: MainTextStyle.boldTextStyle(
            fontSize: 15,
            color: MainColors.onSecondary,
          ),
        ),
        12.ph,
        TransactionWidget(state: state),
      ],
    );
  }
}
