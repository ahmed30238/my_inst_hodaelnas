import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_cubit.dart';
import 'package:eazifly/presentation/view/notification/notification_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditVisaCardBottomSheet extends StatelessWidget {
  final FinancialTransactionsCubit cubit;
  final int paymentMethodIdDelete;
  final int paymentMethodIdFav;

  const EditVisaCardBottomSheet({
    super.key,
    required this.cubit,
    required this.paymentMethodIdDelete,
    required this.paymentMethodIdFav,
  });

  @override
  Widget build(BuildContext context) {
    return CustomBottomSheetDesign(
      radius: 16.r,
      width: double.infinity,
      widget: Padding(
        padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 20.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Delete Option
            BlocBuilder(
              bloc: cubit,
              builder: (context, state) {
                return GestureDetector(
                  onTap: cubit.deleteAssignedPaymentMethodLoader
                      ? null
                      : () {
                          cubit
                              .deleteAssigedPaymentMethod(
                                paymentMethodIdDelete,
                                context,
                              )
                              .then((value) {
                                if (!context.mounted) {
                                  return;
                                }
                                back(context);
                              });
                        },
                  child: SizedBox(
                    height: 48.h,
                    child: Row(
                      children: [
                        Text(
                          "حذف",
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 16,
                            color: cubit.deleteAssignedPaymentMethodLoader
                                ? Colors.grey
                                : null,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        if (cubit.deleteAssignedPaymentMethodLoader)
                          SizedBox(
                            width: 16.w,
                            height: 16.h,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Theme.of(context).primaryColor,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),

            // SizedBox(height: 16.h),

            // Favorite Option
            BlocBuilder(
              bloc: cubit,
              builder: (context, state) {
                return GestureDetector(
                  onTap: cubit.assignFavouritePaymentMethodLoader
                      ? null
                      : () {
                          cubit
                              .assignFavouritePaymentMethod(
                                paymentMethodIdFav,
                                context,
                              )
                              .then((value) {
                                if (!context.mounted) {
                                  return;
                                }
                                back(context);
                              });
                        },
                  child: SizedBox(
                    height: 48.h,
                    child: Row(
                      children: [
                        Text(
                          "تعيين كمفضل",
                          style: MainTextStyle.boldTextStyle(
                            fontSize: 16,
                            color: cubit.assignFavouritePaymentMethodLoader
                                ? Colors.grey
                                : null,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        if (cubit.assignFavouritePaymentMethodLoader)
                          SizedBox(
                            width: 16.w,
                            height: 16.h,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Theme.of(context).primaryColor,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
