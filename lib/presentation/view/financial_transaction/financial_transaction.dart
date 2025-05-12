import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_cubit.dart';
import 'package:eazifly/presentation/view/financial_transaction/widgets/financial_operation_row_widget.dart';
import 'package:eazifly/presentation/view/financial_transaction/widgets/monthly_automatic_transaction_row_widget.dart';
import 'package:eazifly/presentation/view/financial_transaction/widgets/transaction_historylstview.dart';
import 'package:eazifly/presentation/view/financial_transaction/widgets/visa_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FinancialTransaction extends StatefulWidget {
  const FinancialTransaction({super.key});

  @override
  State<FinancialTransaction> createState() => _FinancialTransactionState();
}

class _FinancialTransactionState extends State<FinancialTransaction> {
  @override
  void initState() {
    FinancialTransactionsCubit.get(context).getMyRequests();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // FinancialTransactionsCubit cubit = FinancialTransactionsCubit.get(context);
    const Color white = MainColors.white;
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "المعاملات المالية",
        leadingText: "الاعدادت",
        onLeadinTap: () => Navigator.pushNamed(
          context,
          RoutePaths.settingsPath,
        ),
        isCenterTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          24.ph,
          const VisaCardWidgt(white: white),
          16.ph,
          const FinanciaOperationRowWdget(),
          20.ph,
         MonthlyAutomaticTransactionRowWidget(
          value: false,
          onChanged: (v){},
         ),
          24.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Text(
              "سجل المعاملات المالية",
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.grayTextColors,
              ),
            ),
          ),
          TransactionHistoryListView(
            onTap: () => Navigator.pushNamed(
              context,
              RoutePaths.transferBillScreen,
            ),
          ),
        ],
      ),
    );
  }
}
