import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/network/handle_token.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/settings/accountdata_cubit.dart';
import 'package:eazifly/presentation/view/account_data/widgets/profile_image_widget.dart';
import 'package:eazifly/presentation/view/account_data/widgets/user_name_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AccountData extends StatelessWidget {
  const AccountData({super.key});

  @override
  Widget build(BuildContext context) {
    AccountdataCubit cubit = AccountdataCubit.get(context);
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
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          24.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) => ProfileImageWidget(
              decorationImage: DecorationImage(
                fit: BoxFit.cover,
                image: cubit.profileImage != null
                    ? FileImage(
                        cubit.profileImage!,
                      )
                    : const AssetImage(
                        MyImages.persona,
                      ),
              ),
              onEditTap: () {
                cubit.pickProfileImageFroGallery();
              },
            ),
          ),
          18.ph,
          const UserNameText(),
          32.ph,
          const TitledFormFieldItem(
            enabled: false,
            formfieldHintText: "محمد عصام المليجي",
            titleText: "إسم المستخدم بالعربية",
          ),
          16.ph,
          const TitledFormFieldItem(
            enabled: false,
            titleText: "إسم المستخدم بالإنجليزية",
            formfieldHintText: "",
            formfieldEnText: "Ahmed Salama",
          ),
          16.ph,
          const TitledFormFieldItem(
            enabled: false,
            titleText: "البريد الالكتروني",
            formfieldHintText: "",
            formfieldEnText: "Ahmed@gmail.com",
            iconWidget: Icon(
              Icons.done_all_outlined,
              color: MainColors.blueMoreTextColor,
            ),
          ),
          16.ph,
          const TitledFormFieldItem(
            enabled: false,
            titleText: "كلمة المرور",
            iconWidget: Icon(
              Icons.done_all_outlined,
              color: MainColors.blueMoreTextColor,
            ),
            formfieldHintText: "Ahmed@gmail.com",
          ),
          62.ph,
          CustomElevatedButton(
            text: "تسجيل خروج",
            onPressed: () async {
              await TokenUtil.clearToken();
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
