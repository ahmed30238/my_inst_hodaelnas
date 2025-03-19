import 'package:eazifly/core/enums/transaction_states.dart';
import 'package:eazifly/presentation/view/financial_transaction/widgets/financial_transaction_history_row_widge.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';

class TransactionHistoryListView extends StatelessWidget {
  final VoidCallback? onTap;

  const TransactionHistoryListView({
    super.key,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        itemBuilder: (context, index) => FinancialTransactionHistoryRowWidget(
          onTap: onTap,
          state: index == 0
              ? TransactionState.underreview
              : index == 1
                  ? TransactionState.succeeded
                  : TransactionState.failed,
        ),
        separatorBuilder: (context, index) => const SeparatedWidget(
          verticalPadding: 0,
        ),
        itemCount: 3,
      ),
    );
  }
}
