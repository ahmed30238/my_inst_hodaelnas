import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_cubit.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/titled_dropdown.dart';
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
          Form(
            key: cubit.withdrawFormKey,
            child: Expanded(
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
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly
                    ],
                    validator: customValidation,
                    enTextColor: MainColors.blackText,
                    iconWidget: 0.ph,
                  ),
                  24.ph,
                  TitledFormFieldItem(
                    titleText: "ملاحظة",
                    formfieldHintText: "ضع ملاحظتك هنا",
                    validator: customValidation,
                    controller: cubit.noteController,
                    // formfieldEnText: "ج.م",
                    enTextColor: MainColors.blackText,
                    iconWidget: 0.ph,
                  ),
                  24.ph,
                  InkWell(
                    onTap: () => showModalSheet(
                      isFixedSize: true,
                      safeArea: true,
                      maxHeight: 407.h,
                      minHeight: 400.h,
                      context,
                      widget: CustomBottomSheetDesign(
                        height: 407.h,
                        widget: ListView(
                          children: [
                            24.ph,
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: Text(
                                "أختر الطريقة المناسبة",
                                style: MainTextStyle.boldTextStyle(
                                  fontSize: 12,
                                  color: MainColors.grayTextColors,
                                ),
                              ),
                            ),
                            8.ph,
                            ListView.separated(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (context, index) => CustomListTile(
                                iconContainerColor:
                                    MainColors.veryLightGrayFormField,
                                isFavourite: index == 1 ? true : false,
                                title: "Master Card",
                                icon: MyImages.bankLogo,
                                secondTitle:
                                    "54454545451".replaceRange(5, 8, "****"),
                                subTitle: index == 1
                                    ? "رقم الهاتف 01013514948"
                                        .replaceRange(11, 18, "******")
                                    : "تاريخ الإنتهاء 6 / 2026",
                                isDoubleText: index == 1 ? false : true,
                                trailing: const Icon(Icons.more_horiz_rounded),
                              ),
                              separatorBuilder: (context, index) =>
                                  const SeparatedWidget(
                                verticalPadding: 0,
                              ),
                              itemCount: 3,
                            ),
                          ],
                        ),
                      ),
                    ),
                    child: const TitledDropDownField(
                      hintText: "مثال : حساب بنكي",
                      enabled: false,
                      items: [],
                      title: "أختر طريقة السحب",
                    ),
                  ),
                ],
              ),
            ),
          ),
          // const Spacer(),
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
                color: MainColors.blueTextColor,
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
