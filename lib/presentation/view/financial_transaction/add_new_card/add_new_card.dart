import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_qbank/widgets/titled_dropdown.dart';
import 'package:eazifly/presentation/view/notification/notification_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddNewCardScreen extends StatelessWidget {
  const AddNewCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "أضافة كارت جديد",
        leadingText: "الحسابات",
        isCenterTitle: true,
        onLeadinTap: () => back(context),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              children: [
                40.ph,
                InkWell(
                  onTap: () => showModalSheet(
                    minHeight: 249.h,
                    maxHeight: 250.h,
                    isFixedSize: true,
                    safeArea: true,
                    context,
                    widget: CustomBottomSheetDesign(
                      widget: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          36.ph,
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 24.w),
                            child: Text(
                              "برجاء إختيار البرنامج المناسب للإختبار",
                              style: MainTextStyle.boldTextStyle(fontSize: 14),
                            ),
                          ),
                          12.ph,
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) => BankChooseItem(
                              isSelected: index == 0,
                            ),
                            itemCount: 3,
                          ),
                        ],
                      ),
                    ),
                  ),
                  child: const TitledDropDownField(
                    hintText: "مثال : البنك الأهلي",
                    items: [],
                    title: "إسم البنك",
                    // onTap: () =>
                    enabled: false,
                  ),
                ),
                24.ph,
                TitledFormFieldItem(
                  titleText: "رقم الحساب",
                  formfieldHintText: "1293 - 5973 - 7363 - 8363",
                  iconWidget: 0.ph,
                ),
                24.ph,
                TitledFormFieldItem(
                  titleText: "IbAN",
                  formfieldHintText: "ُEx",
                  iconWidget: 0.ph,
                ),
              ],
            ),
          ),
          8.ph,
          CustomElevatedButton(
            text: "اضافة",
            onPressed: () {},
            color: MainColors.blueTextColor,
            elevatedButtonWidth: 343.w,
            elevatedButtonheight: 48.h,
            radius: 16.r,
          ),
          48.ph,
        ],
      ),
    );
  }
}

class BankChooseItem extends StatelessWidget {
  final bool isSelected;
  const BankChooseItem({
    super.key,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 12.h,
      ),
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      height: 52.h,
      width: double.infinity,
      decoration: BoxDecoration(
        color: isSelected ? MainColors.lightblue : MainColors.white,
        borderRadius: 8.cr,
      ),
      child: Text(
        "البنك الاهلي المصري",
        style: MainTextStyle.boldTextStyle(
          fontSize: 14,
          color:
              isSelected ? MainColors.blueMoreTextColor : MainColors.blackText,
        ),
      ),
    );
  }
}
