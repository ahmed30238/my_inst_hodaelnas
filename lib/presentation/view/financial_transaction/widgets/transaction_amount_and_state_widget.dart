import 'package:eazifly/core/enums/transaction_states.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/financial_transaction/widgets/transaction_state_btn_widget.dart';
import 'package:flutter/material.dart';
class TransactionAmountAndStateWidget extends StatelessWidget {
  final TransactionState state;
  const TransactionAmountAndStateWidget({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          "2000 ج.م",
          style: MainTextStyle.boldTextStyle(
            fontSize: 15,
            color: MainColors.blackText,
          ),
        ),
        12.ph,
        TransactionWidget(state: state,),
      ],
    );
  }
}