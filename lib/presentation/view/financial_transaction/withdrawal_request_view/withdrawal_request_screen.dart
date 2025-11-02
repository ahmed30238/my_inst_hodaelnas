import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_cubit.dart';
import 'package:eazifly/presentation/view/financial_transaction/withdrawal_request_view/withdrawal_request_helper_method.dart';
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
                  GestureDetector(
                    onTap: () {
                      log("tapping");
                      onChoosePaymentMethodTapped(
                        cubit: cubit,
                        context: context,
                      );
                      log("message");
                    },
                    child: AbsorbPointer(
                      absorbing: true,
                      child: TitledFormFieldItem(
                        iconWidget: 0.ph,
                        controller: cubit.selectedPaymentMethodController,
                        suffIcon: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Icon(Icons.arrow_drop_down_outlined),
                        ),
                        titleText: "أختر طريقة السحب",
                        formfieldHintText: "مثال : حساب بنكي",
                      ),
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
