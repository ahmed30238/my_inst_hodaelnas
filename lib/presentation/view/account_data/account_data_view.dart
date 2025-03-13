import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AccountData extends StatelessWidget {
  const AccountData({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        onLeadinTap: () => Navigator.pop(context),
        mainTitle: "معلومات الحساب",
        leadingText: "الاعدادات",
        isCenterTitle: true,
        customAction: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: const AppbarIconWidget(
              iconWidget: Icon(
                Icons.edit,
              ),
            ),
          )
        ],
        leadingIcon: Icons.arrow_back_ios,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          24.ph,
          const ProfileImageWidget(
            image: MyImages.grad,
          ),
          18.ph,
          const UserNameText(),
          32.ph,
          const TitledFormFieldItem(
            formfieldHintText: "محمد عصام المليجي",
            titleText: "إسم المستخدم بالعربية",
          ),
          16.ph,
          const TitledFormFieldItem(
            titleText: "إسم المستخدم بالإنجليزية",
            formfieldHintText: "",
            formfieldEnText: "Ahmed Salama",
          ),
          16.ph,
          const TitledFormFieldItem(
            titleText: "البريد الالكتروني",
            formfieldHintText: "",
            formfieldEnText: "Ahmed@gmail.com",
            iconWidget: Icon(
              Icons.add,
            ),
          ),
          16.ph,
          const TitledFormFieldItem(
            titleText: "كلمة المرور",
            iconWidget: Icon(Icons.security_update_warning),
            formfieldHintText: "Ahmed@gmail.com",
          ),
          62.ph,
          CustomElevatedButton(
            text: "تسجيل خروج",
            onPressed: () {},
            color: MainColors.blueTextColor,
            radius: 16.r,
            elevatedButtonheight: 48.h,
            elevatedButtonWidth: 343.w,
          ),
        ],
      ),
    );
  }
}

class TitledFormFieldItem extends StatelessWidget {
  final String titleText;
  final int? maxLines;
  final Widget? iconWidget;
  final String formfieldHintText;
  final String? formfieldEnText;
  final double? formFieldheight;

  final Widget? suffIcon;
  const TitledFormFieldItem({
    super.key,
    required this.titleText,
    this.suffIcon,
    required this.formfieldHintText,
    this.formfieldEnText,
    this.formFieldheight,
    this.iconWidget,
    this.maxLines,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              titleText,
              style: MainTextStyle.boldTextStyle(
                fontSize: 14,
                color: MainColors.blackText,
              ),
            ),
            8.pw,
            iconWidget ??
                Container(
                  height: 26.h,
                  width: 66.w,
                  decoration: BoxDecoration(
                    color: MainColors.lightblue,
                    borderRadius: BorderRadius.circular(
                      8.r,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "قيد المراجعة",
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 11,
                        color: MainColors.blueTextColor,
                      ),
                    ),
                  ),
                )
          ],
        ),
        8.ph,
        SizedBox(
          // height: formFieldheight ?? 44.h,
          child: CustomTextFormField(
            maxLines: maxLines,
            hintText: formfieldHintText,
            suffixIconWidget: suffIcon ??
                Padding(
                  padding: EdgeInsets.only(left: 12.w),
                  child: Text(
                    formfieldEnText ?? '',
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.formFieldgrayTextColor,
                    ),
                  ),
                ),
          ),
        ),
      ],
    );
  }
}

class UserNameText extends StatelessWidget {
  const UserNameText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Text(
        "Ahmed Salama",
        style: MainTextStyle.boldTextStyle(
          fontSize: 16,
          color: MainColors.blackText,
        ),
      ),
    );
  }
}

class ProfileImageWidget extends StatelessWidget {
  final String image;
  final bool? isEditable;
  final double? width;
  final double? height;
  final double? borderWidth;
  final Color? borderColor;
  const ProfileImageWidget({
    super.key,
    required this.image,
    this.isEditable = true,
    this.height,
    this.borderColor,
    this.borderWidth,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.loose,
      children: [
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            height: height ?? 100.h,
            width: width ?? 100.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color:borderColor ??MainColors.blueTextColor,
                width:borderWidth?? 3.w,
              ),
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(
                  image,
                ),
              ),
            ),
          ),
        ),
        isEditable!
            ? Positioned(
                bottom: 0,
                right: 127.w,
                child: CircleAvatar(
                  backgroundColor: MainColors.blueTextColor,
                  radius: 15.r,
                  child: Icon(
                    Icons.edit_calendar_rounded,
                    size: 20.r,
                    color: Colors.white,
                  ),
                ),
              )
            : 0.ph,
      ],
    );
  }
}
