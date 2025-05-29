import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/change_password/change_password_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key});

  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = ChangePasswordCubit.get(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        onLeadinTap: () => Navigator.pop(context),
        mainTitle: "معلومات الحساب",
        leadingText: "الاعدادات",
        isCenterTitle: true,
        leadingIcon: Icons.arrow_back_ios,
      ),
      body: Column(
        children: [
          Expanded(
            child: Form(
              key: cubit.formKey,
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                children: [
                  24.ph,
                  BlocBuilder(
                    bloc: cubit,
                    builder: (context, state) => TitledFormFieldItem(
                      maxLines: 1,
                      isSecured: cubit.currentPasswordVisibility,
                      titleText: " تأكيد كلمة المرور",
                      suffIcon: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 12.h,
                        ),
                        child: InkWell(
                          onTap: () => cubit.changeCurrentVisibility(),
                          child: SvgPicture.asset(
                            MyImages.eyeOff,
                          ),
                        ),
                      ),
                      controller: cubit.currentPassword,
                      validator: cubit.validateCurrentPassword,
                      iconWidget: 0.ph,
                      formfieldHintText: "*****",
                    ),
                  ),
                  16.ph,
                  BlocBuilder(
                    bloc: cubit,
                    builder: (context, state) => TitledFormFieldItem(
                      maxLines: 1,
                      isSecured: cubit.newPasswordVisibility,
                      titleText: " تأكيد كلمة المرور",
                      suffIcon: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 12.h,
                        ),
                        child: InkWell(
                          onTap: () => cubit.changeNewVisibility(),
                          child: SvgPicture.asset(
                            MyImages.eyeOff,
                          ),
                        ),
                      ),
                      controller: cubit.newPassword,
                      validator: cubit.validateNewPassword,
                      iconWidget: 0.ph,
                      formfieldHintText: "*****",
                    ),
                  ),
                  16.ph,
                  BlocBuilder(
                    bloc: cubit,
                    builder: (context, state) => TitledFormFieldItem(
                      maxLines: 1,
                      isSecured: cubit.confirmPasswordVisibility,
                      titleText: " تأكيد كلمة المرور",
                      suffIcon: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 12.h,
                        ),
                        child: InkWell(
                          onTap: () => cubit.changeConfirmVisibility(),
                          child: SvgPicture.asset(
                            MyImages.eyeOff,
                          ),
                        ),
                      ),
                      controller: cubit.confirmPassword,
                      validator: cubit.validatePasswordConfirmation,
                      iconWidget: 0.ph,
                      formfieldHintText: "*****",
                    ),
                  ),
                ],
              ),
            ),
          ),
          40.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) => CustomElevatedButton(
              text: "تغيير كلمة المرور",
              onPressed: cubit.changePasswordoader
                  ? () {}
                  : () {
                      cubit.changePassword(context);
                    },
              color: MainColors.blueTextColor,
              radius: 16.r,
              height: 48.h,
              width: 343.w,
              child: cubit.changePasswordoader
                  ? const CircularProgressIndicator.adaptive()
                  : null,
            ),
          ),
          32.ph,
        ],
      ),
    );
  }
}
// password 11111111A#