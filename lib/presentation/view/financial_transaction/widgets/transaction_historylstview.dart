import 'package:eazifly/core/component/no_data_animated_image_widget.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_cubit.dart';
import 'package:eazifly/presentation/view/financial_transaction/widgets/financial_transaction_history_row_widge.dart';
import 'package:eazifly/presentation/view/financial_transaction/widgets/financial_transaction_history_row_widget_shimmer.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransactionHistoryListView extends StatelessWidget {
  final VoidCallback? onTap;
  const TransactionHistoryListView({
    super.key,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    FinancialTransactionsCubit cubit = FinancialTransactionsCubit.get(context);

    return BlocBuilder(
      bloc: cubit,
      builder: (context, state) => Expanded(
        child: cubit.getRequestsLoader
            ? SizedBox(
                height: 300.h,
                child: ListView.separated(
                  itemBuilder: (context, index) {
                    return const FinancialTransactionHistoryRowWidgetShimmer();
                  },
                  separatorBuilder: (context, index) => const SeparatedWidget(
                    verticalPadding: 0,
                  ),
                  itemCount: 3,
                ),
              )
            : cubit.getMyRequestsEntities!.data!.isEmpty
                ? NoDataAnimatedImageWidget(
                    message: "No Requests Found",
                    height: 250.h,
                    width: 250.w,
                  ).center()
                : ListView.separated(
                    itemBuilder: (context, index) {
                      var transactionRequest =
                          cubit.getMyRequestsEntities?.data?[index];
                      return FinancialTransactionHistoryRowWidget(
                        amount:
                            // 200,
                            transactionRequest?.amount ?? -1,
                        onTap: onTap,
                        state:
                            // "pending"
                            transactionRequest?.status ?? "",
                      );
                    },
                    separatorBuilder: (context, index) => const SeparatedWidget(
                      verticalPadding: 0,
                    ),
                    itemCount:
                        // 3,
                        cubit.getMyRequestsEntities?.data?.length ?? 0,
                  ),
      ),
    );
  }
}
