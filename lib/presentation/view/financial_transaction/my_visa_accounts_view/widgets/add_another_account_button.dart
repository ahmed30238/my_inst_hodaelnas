import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/notification/notification_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AddAnotherAccountButton extends StatelessWidget {
  const AddAnotherAccountButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 32.h),
      child: CustomElevatedButton(
        color: MainColors.lightblue,
        elevatedButtonheight: 37.h,
        elevatedButtonWidth: 168.w,
        radius: 32.r,
        text: "",
        onPressed: () {
          showModalSheet(
            minHeight: 369.h,
            maxHeight: 370.h,
            isFixedSize: true,
            isDismissed: true,
            safeArea: true,
            context,
            widget: CustomBottomSheetDesign(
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
                        itemBuilder: (context, index) =>
                            TransactionMethodContainer(
                          isSelected: index == 0 ? true : false,
                          onTap: () => index == 0
                              ? Navigator.pushNamed(
                                  context,
                                  RoutePaths.addNewCardPath,
                                )
                              : null,
                        ),
                        separatorBuilder: (context, index) => 12.ph,
                        itemCount: 4,
                      ),
                    ),
                  ],
                ),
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
              colorFilter: const ColorFilter.mode(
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
  final void Function()? onTap;
  const TransactionMethodContainer({
    super.key,
    this.isSelected = false,
    this.onTap,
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
              "حساب بنكي",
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
