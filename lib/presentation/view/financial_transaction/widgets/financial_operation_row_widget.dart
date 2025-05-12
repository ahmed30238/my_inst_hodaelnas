import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_cubit.dart';
import 'package:eazifly/presentation/view/financial_transaction/widgets/dummy_data.dart';
import 'package:eazifly/presentation/view/financial_transaction/widgets/icon_text_column.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FinanciaOperationRowWdget extends StatelessWidget {
  
  const FinanciaOperationRowWdget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
        FinancialTransactionsCubit cubit = FinancialTransactionsCubit.get(context);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 65.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          financialOperationsList.length,
          (index) => InkWell(
            onTap: () => Navigator.pushNamed(
              arguments: cubit,
              context,
              paths[index],
            ),
            child: IconTextColumn(
              width: 40.w,
              height: 40.h,
              icon: financialOperationsList[index].icon,
              text: financialOperationsList[index].text,
            ),
          ),
        ),
      ),
    );
  }
}

var paths = [
  RoutePaths.withdrawalRequestPath,
  RoutePaths.aboutAppPath,
  RoutePaths.myVisaAccountPath,
];
