import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/financial/financial_transactions_cubit.dart';
import 'package:eazifly/presentation/view/notification/notification_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AddAnotherAccountButton extends StatelessWidget {
  final FinancialTransactionsCubit cubit;
  const AddAnotherAccountButton({
    super.key,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 32.h),
      child: CustomElevatedButton(
        color: MainColors.lightblue,
        height: 37.h,
        width: 168.w,
        radius: 32.r,
        text: "",
        onPressed: () {
          cubit.getAvailablePaymentMethod();
          showModalSheet(
            minHeight: 369.h,
            maxHeight: 370.h,
            isFixedSize: true,
            isDismissed: true,
            safeArea: true,
            context,
            widget: BlocProvider.value(
              value: cubit,
              child: BlocBuilder(
                bloc: cubit,
                builder: (context, state) {
                  if (cubit.getAvailablepaymentMethodLoader) {
                    return CustomBottomSheetDesign(
                      height: 120.h,
                      radius: 16.r,
                      widget:
                          const CircularProgressIndicator.adaptive().center(),
                    );
                  }
                  var availableMethods =
                      cubit.getAvailablePaymentMethodsEntity?.data;
                  return CustomBottomSheetDesign(
                    height: 369.h,
                    radius: 16.r,
                    widget: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        children: [
                          24.ph,
                          Text(
                            "إضافة طريقة تحويل مالي",
                            style: MainTextStyle.boldTextStyle(fontSize: 14),
                          ),
                          20.ph,
                          Align(
                            alignment: Alignment.topRight,
                            child: Text(
                              "أختر الطريقة المناسبة",
                              style: MainTextStyle.mediumTextStyle(
                                fontSize: 12,
                                color: MainColors.grayTextColors,
                              ),
                            ),
                          ),
                          8.ph,
                          Expanded(
                            child: ListView.separated(
                              itemBuilder: (context, index) {
                                var availableItem = availableMethods?[index];
                                bool isSelected =
                                    cubit.chosenPaymentMethodIndex == index;
                                return TransactionMethodContainer(
                                  title: availableItem?.title ?? "",
                                  isSelected: isSelected,
                                  onTap: () {
                                    cubit.changeChosenPaymentMethodIndex(
                                      index,
                                      context,
                                    );
                                  },
                                );
                              },
                              separatorBuilder: (context, index) => 12.ph,
                              itemCount: availableMethods?.length ?? 0,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              MyImages.cash,
              height: 16.h,
              width: 16.w,
              fit: BoxFit.scaleDown,
              colorFilter: ColorFilter.mode(
                MainColors.blueTextColor,
                BlendMode.srcIn,
              ),
            ),
            8.pw,
            Text(
              "إضافة حساب أخر",
              style: MainTextStyle.boldTextStyle(
                fontSize: 15,
                color: MainColors.blueTextColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TransactionMethodContainer extends StatelessWidget {
  final bool isSelected;
  final String title;
  final void Function()? onTap;
  const TransactionMethodContainer({
    super.key,
    this.isSelected = false,
    this.onTap,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        height: 48.h,
        decoration: BoxDecoration(
          color: isSelected ? MainColors.lightblue : MainColors.white,
          border: Border.all(
            color: isSelected
                ? MainColors.blueTextColor
                : MainColors.grayBorderColor,
          ),
          borderRadius: 8.cr,
        ),
        child: Row(
          children: [
            SvgPicture.asset(
              MyImages.cash,
              colorFilter: ColorFilter.mode(
                isSelected ? MainColors.blueTextColor : MainColors.blackText,
                BlendMode.srcIn,
              ),
            ),
            8.pw,
            Text(
              title,
              style: MainTextStyle.boldTextStyle(
                fontSize: 14,
                color: isSelected
                    ? MainColors.blueTextColor
                    : MainColors.blackText,
              ),
            ),
            const Spacer(),
            Icon(
              Icons.arrow_forward_ios,
              size: 10.r,
              color:
                  isSelected ? MainColors.blueTextColor : MainColors.blackText,
            ),
          ],
        ),
      ),
    );
  }
}
