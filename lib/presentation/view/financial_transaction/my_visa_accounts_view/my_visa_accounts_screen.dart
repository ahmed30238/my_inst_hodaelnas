import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/no_data_animated_image_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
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
import 'package:shimmer/shimmer.dart';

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
    cubit.getAssignedPaymentMethods();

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
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          24.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              if (cubit.getAssignedPaymentMethodLoader) {
                return Center(child: buildShimmerLoading());
              }

              var accountList = cubit.getAssignedPaymentMethodEntities?.data;

              if (accountList == null || accountList.isEmpty) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const NoDataAnimatedImageWidget(
                      message: "ليس لديك حساب استلام",
                    ).center()
                  ],
                );
              }
              return Expanded(
                child: ListView.separated(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    var accountItem =
                        cubit.getAssignedPaymentMethodEntities?.data?[index];
                    return SizedBox(
                      height: 67.h,
                      child: CustomListTile(
                        iconContainerColor: MainColors.inputFill,
                        isFavourite: accountItem?.isFavourite ?? false,
                        title: accountItem?.accountInformation?.cardNumber ??
                            "no title",
                        icon: MyImages.bankLogo,
                        secondTitle: accountItem?.paymentMethodData?.title,
                        subTitle: accountItem?.accountInformation?.name,
                        isDoubleText: true,
                        trailing: TrailingWidgetForPaymentAccounts(
                          cubit: cubit,
                          paymentMethodIdDelete: accountItem?.id ?? -1,
                          paymentMethodIdFav:
                              accountItem?.paymentMethodData?.id ?? -1,
                        ),
                      ),
                    );
                  },
                  separatorBuilder: (context, index) => 12.ph,
                  itemCount: accountList.length,
                ),
              );
            },
          ),
          const Spacer(),
          AddAnotherAccountButton(
            cubit: cubit,
          ),
        ],
      ),
    );
  }
}

class TrailingWidgetForPaymentAccounts extends StatelessWidget {
  final FinancialTransactionsCubit cubit;
  final int paymentMethodIdDelete;
  final int paymentMethodIdFav;
  const TrailingWidgetForPaymentAccounts({
    super.key,
    required this.cubit,
    required this.paymentMethodIdDelete,
    required this.paymentMethodIdFav,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showModalSheet(
        context,
        isFixedSize: true,
        minHeight: 150.h, // 192 in case we added edit btn,
        maxHeight: 150.h,
        safeArea: true,
        isDismissed: true,
        widget: EditVisaCardBottomSheet(
          cubit: cubit,
          paymentMethodIdDelete: paymentMethodIdDelete,
          paymentMethodIdFav: paymentMethodIdFav,
        ),
      ),
      child: const Icon(
        Icons.more_horiz_rounded,
      ),
    );
  }
}

Widget buildShimmerLoading() {
  return Shimmer.fromColors(
    baseColor: Colors.grey[300]!,
    highlightColor: Colors.grey[100]!,
    child: SizedBox(
      height: 550.h,
      child: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: 8,
        itemBuilder: (_, __) => Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: Container(
            height: 67.h,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
    ),
  );
}
