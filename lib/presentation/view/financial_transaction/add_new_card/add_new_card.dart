import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_cubit.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddNewCardScreen extends StatefulWidget {
  const AddNewCardScreen({super.key});

  @override
  State<AddNewCardScreen> createState() => _AddNewCardScreenState();
}

class _AddNewCardScreenState extends State<AddNewCardScreen> {
  late FinancialTransactionsCubit cubit;

  @override
  void initState() {
    cubit = context.read<FinancialTransactionsCubit>();
    super.initState();
    log("fields count is ${cubit.addNewCardFields.length}");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "أضافة كارت جديد",
        leadingText: "الحسابات",
        isCenterTitle: true,
        onLeadinTap: () => back(context),
      ),
      body:
          BlocListener<FinancialTransactionsCubit, FinancialTransactionsState>(
            bloc: cubit,
            listener: (context, state) {
              if (state is AssignPaymentMethodSuccessState) {
                // يمكن إضافة أي أكشن إضافي هنا عند النجاح
                log("Payment method assigned successfully");
              } else if (state is AssignPaymentMethodErrorState) {
                log("Error assigning payment method: ${state.errorMessage}");
              }
            },
            child: Column(
              children: [
                40.ph,
                BlocBuilder<
                  FinancialTransactionsCubit,
                  FinancialTransactionsState
                >(
                  bloc: cubit,
                  builder: (context, state) {
                    return Expanded(
                      child: Form(
                        key: cubit.formKey,
                        child: ListView.separated(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          itemCount: cubit.addNewCardFields.length,
                          separatorBuilder: (context, index) => 24.ph,
                          itemBuilder: (context, index) {
                            String title =
                                cubit
                                    .getAvailablePaymentMethodsEntity
                                    ?.data?[cubit.chosenPaymentMethodIndex]
                                    .paymentMethodsInformation
                                    ?.columns?[index] ??
                                "";
                            bool isPassword = title == "password";
                            bool isCardNumber = title == "card_number";
                            return TitledFormFieldItem(
                              titleText: title,
                              formfieldHintText: title,
                              controller: cubit.addNewCardFields[index],
                              iconWidget: 0.ph,
                              validator: customValidation,
                              isSecured: isPassword ? cubit.isPassword : null,
                              suffIcon: isPassword
                                  ? GestureDetector(
                                      onTap: () {
                                        cubit.changeIsPassword();
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 16.w,
                                        ),
                                        child: const Icon(Icons.visibility),
                                      ),
                                    )
                                  : null,
                              keyboardType: isPassword
                                  ? TextInputType.visiblePassword
                                  : isCardNumber
                                  ? TextInputType.number
                                  : null,
                              maxLines: isPassword ? 1 : null,
                              inputFormatters: isCardNumber
                                  ? [FilteringTextInputFormatter.digitsOnly]
                                  : null,
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
                8.ph,
                BlocBuilder<
                  FinancialTransactionsCubit,
                  FinancialTransactionsState
                >(
                  bloc: cubit,
                  builder: (context, state) {
                    bool isLoading = cubit.assignPaymentMethodLoader;

                    return CustomElevatedButton(
                      text: isLoading ? "جاري الإضافة..." : "اضافة",
                      onPressed: isLoading
                          ? () {}
                          : () {
                              cubit.assignInstructorPayment(context);
                            },
                      color: MainColors.primary,
                      width: 343.w,
                      height: 48.h,
                      radius: 16.r,
                      child: isLoading
                          ? const CircularProgressIndicator.adaptive()
                          : null,
                    );
                  },
                ),
                48.ph,
              ],
            ),
          ),
    );
  }
}

class BankChooseItem extends StatelessWidget {
  final bool isSelected;
  const BankChooseItem({super.key, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      height: 52.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: isSelected ? MainColors.surface : MainColors.background,
        borderRadius: 8.cr,
      ),
      child: Text(
        "البنك الاهلي المصري",
        style: MainTextStyle.boldTextStyle(
          fontSize: 14,
          color: isSelected ? MainColors.secondaryDark : MainColors.onSecondary,
        ),
      ),
    );
  }
}
