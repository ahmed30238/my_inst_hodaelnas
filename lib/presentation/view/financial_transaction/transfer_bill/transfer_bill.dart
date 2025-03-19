import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/horizntal_divider.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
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
                    color: MainColors.grayTextColors,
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
                        color: MainColors.blackText,
                      ),
                    ),
                    Text(
                      "13600   ج.م",
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 14,
                        color: MainColors.blackText,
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

class BillDetailsContainer extends StatelessWidget {
  const BillDetailsContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      height: 245.h,
      width: double.infinity,
      decoration: const BoxDecoration(
        color: MainColors.veryLightGrayFormField,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 74.w,
            child: Text(
              "إسم البرنامج",
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.grayTextColors,
              ),
            ).center(),
          ),
          4.ph,
          Text(
            "الرياضيات للصف السادس الإبتدائي",
            style: MainTextStyle.boldTextStyle(
              fontSize: 14,
              color: MainColors.blackText,
            ),
          ),
          8.ph,
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) => BillDetails(
              text: billDetailsModelList[index].text,
              discriminiation: billDetailsModelList[index].discrimination,
              price: billDetailsModelList[index].price,
            ),
            separatorBuilder: (context, index) => 12.ph,
            itemCount: 4,
          ),
          12.ph,
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w),
            height: 24.h,
            width: 343.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "الإجمالي بعد الخصومات",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                    color: MainColors.blackText,
                  ),
                ),
                Text(
                  "6800   ج.م",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 14,
                    color: MainColors.blackText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BillDetailsModel {
  final String text;
  final String price;
  final String discrimination;

  BillDetailsModel(
      {required this.text, required this.price, required this.discrimination});
}

var billDetailsModelList = [
  BillDetailsModel(
    text: "إجمالي الساعات",
    price: "20",
    discrimination: "ساعة",
  ),
  BillDetailsModel(
    text: "سعر ساعة البرنامج",
    price: "400",
    discrimination: "ج.م",
  ),
  BillDetailsModel(
    text: "سعر ساعة البرنامج",
    price: "400",
    discrimination: "ج.م",
  ),
  BillDetailsModel(
    text: "سعر ساعة البرنامج",
    price: "400",
    discrimination: "ج.م",
  ),
];

class BillDetails extends StatelessWidget {
  final String text;
  final String price;
  final String discriminiation;
  const BillDetails({
    super.key,
    required this.text,
    required this.price,
    required this.discriminiation,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      height: 24.h,
      width: 327.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: MainTextStyle.mediumTextStyle(
              fontSize: 12,
              color: MainColors.checkBoxBorderGray,
            ),
          ),
          Text(
            "$price   $discriminiation",
            style: MainTextStyle.mediumTextStyle(
              fontSize: 14,
              color: MainColors.checkBoxBorderGray,
            ),
          ),
        ],
      ),
    );
  }
}
