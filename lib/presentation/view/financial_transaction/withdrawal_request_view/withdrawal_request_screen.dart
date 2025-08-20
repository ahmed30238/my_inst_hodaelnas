import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_cubit.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_state.dart';
import 'package:eazifly/presentation/view/notification/notification_view.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/custom_list_tile.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/separated_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WithdrawalRequestScreen extends StatefulWidget {
  const WithdrawalRequestScreen({super.key});

  @override
  State<WithdrawalRequestScreen> createState() =>
      _WithdrawalRequestScreenState();
}

class _WithdrawalRequestScreenState extends State<WithdrawalRequestScreen> {
  @override
  Widget build(BuildContext context) {
    FinancialTransactionsCubit cubit = FinancialTransactionsCubit.get(context);

    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "تقديم طلب سحب ",
        leadingText: "المعاملات المالية",
        onLeadinTap: () => Navigator.of(context).pop(),
        isCenterTitle: true,
        leadingCustomWidth: 120.w,
      ),
      body: Column(
        children: [
          Expanded(
            child: Form(
              key: cubit.withdrawFormKey,
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                children: [
                  24.ph,
                  TitledFormFieldItem(
                    titleText: "المبلغ",
                    formfieldHintText: "12000",
                    controller: cubit.withdrawAmountController,
                    formfieldEnText: "ج.م",
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    validator: customValidation,
                    enTextColor: MainColors.onSecondary,
                    iconWidget: 0.ph,
                  ),
                  24.ph,
                  TitledFormFieldItem(
                    titleText: "ملاحظة",
                    formfieldHintText: "ضع ملاحظتك هنا",
                    validator: customValidation,
                    controller: cubit.noteController,
                    enTextColor: MainColors.onSecondary,
                    iconWidget: 0.ph,
                  ),
                  24.ph,
                  InkWell(
                    onTap: () {
                      cubit.getAssignedPaymentMethods();

                      showModalSheet(
                        isFixedSize: true,
                        safeArea: true,
                        maxHeight: 407.h,
                        minHeight: 400.h,
                        context,
                        widget: BlocProvider.value(
                          value: cubit,
                          child: CustomBottomSheetDesign(
                            height: 407.h,
                            widget: ListView(
                              physics: BouncingScrollPhysics(),
                              children: [
                                24.ph,
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 16.w,
                                  ),
                                  child: Text(
                                    "أختر الطريقة المناسبة",
                                    style: MainTextStyle.boldTextStyle(
                                      fontSize: 12,
                                      color: MainColors.onSurfaceSecondary,
                                    ),
                                  ),
                                ),
                                8.ph,
                                BlocBuilder<
                                  FinancialTransactionsCubit,
                                  FinancialTransactionsState
                                >(
                                  builder: (context, state) {
                                    var assignedPaymentMethods = cubit
                                        .getAssignedPaymentMethodEntities
                                        ?.data;

                                    // حالة التحميل
                                    if (cubit.getAssignedPaymentMethodLoader) {
                                      return SizedBox(
                                        height: 200.h,
                                        child: Center(
                                          child:
                                              CircularProgressIndicator.adaptive(),
                                        ),
                                      );
                                    }

                                    // حالة الخطأ
                                    if (state
                                        is GetAssignedPaymentMethodsErrorState) {
                                      return SizedBox(
                                        height: 200.h,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.error_outline,
                                              size: 48.sp,
                                              color: Colors.red,
                                            ),
                                            16.ph,
                                            Text(
                                              "حدث خطأ أثناء تحميل طرق الدفع",
                                              style:
                                                  MainTextStyle.boldTextStyle(
                                                    fontSize: 14,
                                                    color: MainColors
                                                        .onSurfaceSecondary,
                                                  ),
                                              textAlign: TextAlign.center,
                                            ),
                                            8.ph,
                                            Text(
                                              state.errorMessage,
                                              style:
                                                  MainTextStyle.regularTextStyle(
                                                    fontSize: 12,
                                                    color: MainColors
                                                        .onSurfaceSecondary
                                                        .withValues(alpha: 0.7),
                                                  ),
                                              textAlign: TextAlign.center,
                                            ),
                                            16.ph,
                                            CustomElevatedButton(
                                              text: "إعادة المحاولة",
                                              onPressed: () {
                                                cubit
                                                    .getAssignedPaymentMethods();
                                              },
                                              color: MainColors.primary,
                                              width: 120.w,
                                              height: 40.h,
                                              radius: 8.r,
                                            ),
                                          ],
                                        ),
                                      );
                                    }

                                    // حالة القائمة الفارغة
                                    if (assignedPaymentMethods == null ||
                                        assignedPaymentMethods.isEmpty) {
                                      return SizedBox(
                                        height: 200.h,
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons
                                                  .account_balance_wallet_outlined,
                                              size: 48.sp,
                                              color: MainColors
                                                  .onSurfaceSecondary
                                                  .withValues(alpha: 0.5),
                                            ),
                                            16.ph,
                                            Text(
                                              "لا توجد طرق دفع متاحة",
                                              style:
                                                  MainTextStyle.boldTextStyle(
                                                    fontSize: 14,
                                                    color: MainColors
                                                        .onSurfaceSecondary,
                                                  ),
                                              textAlign: TextAlign.center,
                                            ),
                                            8.ph,
                                            Text(
                                              "يرجى إضافة طريقة دفع أولاً",
                                              style:
                                                  MainTextStyle.regularTextStyle(
                                                    fontSize: 12,
                                                    color: MainColors
                                                        .onSurfaceSecondary
                                                        .withValues(alpha: 0.7),
                                                  ),
                                              textAlign: TextAlign.center,
                                            ),
                                            16.ph,
                                            CustomElevatedButton(
                                              text: "إضافة طريقة دفع",
                                              onPressed: () {
                                                // Navigate to add payment method screen
                                                back(context);
                                                // Navigator.pushNamed(context, '/add-payment-method');
                                              },
                                              color: MainColors.primary,
                                              width: 140.w,
                                              height: 40.h,
                                              radius: 8.r,
                                            ),
                                          ],
                                        ),
                                      );
                                    }

                                    // حالة وجود بيانات
                                    return ListView.separated(
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        var assignedPaymentMethod =
                                            assignedPaymentMethods[index];
                                        return CustomListTile(
                                          onTap: () {
                                            cubit
                                                .fillSelectedPaymentMethodToWithdraw(
                                                  assignedPaymentMethod
                                                          .paymentMethodData
                                                          ?.id ??
                                                      -1,
                                                  title:
                                                      assignedPaymentMethod
                                                          .accountInformation
                                                          ?.name ??
                                                      "",
                                                );
                                            Future.delayed(
                                              Duration(milliseconds: 100),
                                              () => back(context),
                                            );
                                          },
                                          iconContainerColor:
                                              MainColors.inputFill,
                                          isFavourite:
                                              assignedPaymentMethod
                                                  .isFavourite ??
                                              false,
                                          title:
                                              assignedPaymentMethod
                                                  .accountInformation
                                                  ?.name ??
                                              "",
                                          icon: MyImages.bankLogo,
                                          secondTitle: getSecondTitle(
                                            "${assignedPaymentMethod.accountInformation?.cardNumber}",
                                          ),
                                          subTitle:
                                              assignedPaymentMethod
                                                      .paymentMethodData
                                                      ?.title ==
                                                  "wallet"
                                              ? "رقم الهاتف ${assignedPaymentMethod.accountInformation?.cardNumber}"
                                                    .replaceRange(
                                                      11,
                                                      18,
                                                      "******",
                                                    )
                                              : "${assignedPaymentMethod.accountInformation?.cardNumber}",
                                          trailing: const Icon(
                                            Icons.more_horiz_rounded,
                                          ),
                                        );
                                      },
                                      separatorBuilder: (context, index) =>
                                          const SeparatedWidget(
                                            verticalPadding: 0,
                                          ),
                                      itemCount: assignedPaymentMethods.length,
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    child: TitledFormFieldItem(
                      iconWidget: 0.ph,
                      controller: cubit.selectedPaymentMethodController,
                      enabled: false,
                      suffIcon: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Icon(Icons.arrow_drop_down_outlined),
                      ),
                      titleText: "أختر طريقة السحب",
                      formfieldHintText: "مثال : حساب بنكي",
                    ),
                  ),
                ],
              ),
            ),
          ),
          8.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) => Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: CustomElevatedButton(
                text: "إرسال الطلب",
                onPressed: cubit.postWithdrawLoader
                    ? () {}
                    : () {
                        cubit.postWithdrawRequest(context);
                      },
                color: MainColors.primary,
                width: 343.w,
                radius: 16.r,
                child: cubit.postWithdrawLoader
                    ? const CircularProgressIndicator.adaptive()
                    : null,
              ),
            ),
          ),
          48.ph,
        ],
      ),
    );
  }
}

String getSecondTitle(String val) {
  if (val.length > 8) {
    return val.replaceRange(5, 8, "****");
  } else {
    return val;
  }
}
