import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/view/financial_transaction/my_visa_accounts_view/widgets/add_another_account_button.dart';
import 'package:eazifly/presentation/view/financial_transaction/my_visa_accounts_view/widgets/edit_visa_card_bottom_sheet.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/custom_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MyVisaAccountsScreen extends StatelessWidget {
  const MyVisaAccountsScreen({super.key});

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
          Expanded(
            child: ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) => SizedBox(
                height: 67.h,
                child: CustomListTile(
                
                  iconContainerColor: MainColors.veryLightGrayFormField,
                  isFavourite: index == 1 ? true : false,
                  title: "Master Card",
                  icon: MyImages.bankLogo,
                  secondTitle: "54454545451".replaceRange(5, 8, "****"),
                  subTitle: index == 1
                      ? "رقم الهاتف 01013514948".replaceRange(11, 18, "******")
                      : "تاريخ الإنتهاء 6 / 2026",
                  isDoubleText: index == 1 ? false : true,
                  trailing: InkWell(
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
                  ),
                ),
              ),
              separatorBuilder: (context, index) =>  12.ph,
              itemCount: 4,
            ),
          ),
          const AddAnotherAccountButton(),
        ],
      ),
    );
  }
}


