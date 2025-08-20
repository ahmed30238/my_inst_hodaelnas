import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_cubit.dart';
import 'package:eazifly/presentation/view/notification/notification_view.dart';
import 'package:flutter/material.dart';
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
      height: 192.h,
      radius: 16.r,
      width: double.infinity,
      widget: Padding(
        padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 20.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
                height: 48.h,
                child: Text(
                  "تعديل",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 16,
                  ),
                )),
            GestureDetector(
              onTap: () {
                cubit.deleteAssigedPaymentMethod(paymentMethodIdDelete, context).then(
                  (value) {
                    back(context);
                  },
                );
              },
              child: SizedBox(
                  height: 48.h,
                  child: Text(
                    "حذف",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 16,
                    ),
                  )),
            ),
            GestureDetector(
              onTap: () {
                cubit
                    .assignFavouritePaymentMethod(paymentMethodIdFav, context)
                    .then(
                  (value) {
                    back(context);
                  },
                );
              },
              child: SizedBox(
                  height: 48.h,
                  child: Text(
                    "تعيين كمفضل",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 16,
                    ),
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
