import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_cubit.dart';
import 'package:eazifly/presentation/view/financial_transaction/my_visa_accounts_view/widgets/add_another_account_button.dart';
import 'package:eazifly/presentation/view/financial_transaction/my_visa_accounts_view/widgets/edit_visa_card_bottom_sheet.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/custom_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyVisaAccountsScreen extends StatefulWidget {
  const MyVisaAccountsScreen({super.key});

  @override
  State<MyVisaAccountsScreen> createState() => _MyVisaAccountsScreenState();
}

class _MyVisaAccountsScreenState extends State<MyVisaAccountsScreen> {
  late FinancialTransactionsCubit cubit;
  @override
  void initState() {
    cubit = FinancialTransactionsCubit.get(context);
    cubit.getInstructorPaymentMethod();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "حسابات الإستلام",
        leadingText: "المعاملات المالية",
        onLeadinTap: () => back(context),
        isCenterTitle: true,
        leadingCustomWidth: 120.w,
      ),
      body: Column(
        children: [
          24.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              var accountList = cubit.getInstructorPaymentMethodEntities?.data;
              return Expanded(
                child: ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    var accountItem =
                        cubit.getInstructorPaymentMethodEntities?.data?[index];
                    return SizedBox(
                      height: 67.h,
                      child: CustomListTile(
                        iconContainerColor: MainColors.veryLightGrayFormField,
                        isFavourite: index == 1 ? true : false,
                        title: accountItem?.title ?? "no title",
                        icon: MyImages.bankLogo,
                        secondTitle: accountItem?.title == "wallet"
                            ? "${accountItem?.paymentMethodsInformation?.columns?[1]}"
                            : accountItem
                                ?.paymentMethodsInformation?.columns?[2]
                                .replaceRange(2, 5, "****"),

                        // لو محفظة يبقي رقم التليفون لو بنك يبقي تاريخ الانتهاء
                        subTitle:
                            accountItem?.paymentMethodsInformation?.columns?[0],
                        // bank => { column[0] => name,
                        // column[1] => password,
                        // column[2] => cardNumber,}
                        // wallet => { column[0] => phoneNumber,
                        // column[1] => password,
                        // }

                        // index == 1
                        //     ? "رقم الهاتف 01013514948"
                        //         .replaceRange(11, 18, "******")
                        //     : "تاريخ الإنتهاء 6 / 2026",
                        isDoubleText: index == 1 ? false : true,
                        trailing: const TrailingWidgetForPaymentAccounts(),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => 12.ph,
                  itemCount: accountList?.length ?? 0,
                ),
              );
            },
          ),
          const AddAnotherAccountButton(),
        ],
      ),
    );
  }
}

class TrailingWidgetForPaymentAccounts extends StatelessWidget {
  const TrailingWidgetForPaymentAccounts({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showModalSheet(
        context,
        isFixedSize: true,
        minHeight: 192.h,
        maxHeight: 192.h,
        safeArea: true,
        isDismissed: true,
        widget: const EditVisaCardBottomSheet(),
      ),
      child: const Icon(
        Icons.more_horiz_rounded,
      ),
    );
  }
}
