import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/horizntal_divider.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/financial_transaction/transfer_bill/widgets/bill_details_container.dart';
import 'package:eazifly/presentation/view/financial_transaction/transfer_bill/widgets/receiving_method_data.dart';
import 'package:eazifly/presentation/view/financial_transaction/transfer_bill/widgets/sender_data_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TransferBillScreen extends StatelessWidget {
  const TransferBillScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "فاتورة تحويل ",
        leadingText: "الإعدادات",
        customAction: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: SvgPicture.asset(
              MyImages.verticalDots,
            ),
          )
        ],
        isCenterTitle: true,
        onLeadinTap: () => back(context),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        children: [
          16.ph,
          const SenderDataDetails(),
          const CustomHorizontalDivider(),
          const ReceivingMetodDataWidget(),
          const CustomHorizontalDivider(),
          8.ph,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  "بيانات الفاتورة",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                    color: MainColors.onSurfaceSecondary,
                  ),
                ),
              ),
              8.ph,
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) => const BillDetailsContainer(),
                separatorBuilder: (context, index) => 12.ph,
                itemCount: 2,
              ),
              8.ph,
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                height: 24.h,
                width: 343.w,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "الإجمالي المحول",
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 14,
                        color: MainColors.onSecondary,
                      ),
                    ),
                    Text(
                      "13600   ج.م",
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 14,
                        color: MainColors.onSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const CustomHorizontalDivider(),
              30.ph,
            ],
          ),
        ],
      ),
    );
  }
}