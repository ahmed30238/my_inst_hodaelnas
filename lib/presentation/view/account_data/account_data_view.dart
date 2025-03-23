import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/view/account_data/widgets/profile_image_widget.dart';
import 'package:eazifly/presentation/view/account_data/widgets/user_name_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AccountData extends StatelessWidget {
  const AccountData({super.key});

  @override
  Widget build(BuildContext context) {
    // AccountdataCubit cubit = AccountdataCubit.get(context);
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
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                RoutePaths.loginPath,
                (route) => false,
              );
            },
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
