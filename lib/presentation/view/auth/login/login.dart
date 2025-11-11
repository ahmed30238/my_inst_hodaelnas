import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/auth/login/login_cubit.dart';
import 'package:eazifly/presentation/controller/auth/login/login_state.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/config/app_config.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = LoginCubit.get(context);

    return BlocBuilder<LoginCubit, LoginState>(
      builder: (context, state) => Scaffold(
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            color: Colors.white,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.centerRight,
              colors: [
                Color(0xffEAF0FD),
                Color(0xffEAF0FD),
                Color(0xffF8F8FA),
                Color(0xffF8F8FA),
              ],
            ),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Form(
              key: cubit.formKey,
              child: ListView(
                children: [
                  50.ph,
                  SafeArea(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          "هدى للناس",
                          style: GoogleFonts.plusJakartaSans().copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 25.69.sp,
                            color: MainColors.primary,
                          ),
                        ),
                        9.pw,
                        Image.asset(
                          fit: BoxFit.contain,
                          MyImages.appLogo,
                          height: 40.h,
                          width: 40.w,
                        ),
                        // SvgPicture.asset(),
                      ],
                    ),
                  ),
                  50.ph,
                  Text(
                    "مرحبًا بك !",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 24,
                      color: MainColors.onSecondary,
                    ),
                  ),
                  8.ph,
                  Text(
                    "رحلتك التعليمية تبدأ هنا.",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.onSurfaceSecondary,
                    ),
                  ),
                  40.ph,
                  Text(
                    "البريد الإلكتروني أو رقم الهاتف",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.onSecondary,
                    ),
                  ),
                  8.ph,
                  CustomTextFormField(
                    focusNode: cubit.emailFocusNode,
                    hintText: "مثال : ",
                    maxLines: 1,
                    controller: cubit.loginController,
                    onFieldSubmitted: (value) {
                      FocusScope.of(
                        context,
                      ).requestFocus(cubit.passwordFocusNode);
                    },
                    keyboardType: TextInputType.emailAddress,
                    validator: customValidation,
                  ),
                  24.ph,
                  Text(
                    "كلمة المرور",
                    style: MainTextStyle.boldTextStyle(
                      fontSize: 12,
                      color: MainColors.onSecondary,
                    ),
                  ),
                  8.ph,
                  BlocBuilder<LoginCubit, LoginState>(
                    builder: (context, state) {
                      return CustomTextFormField(
                        focusNode: cubit.passwordFocusNode,
                        isSecured: cubit.isVisible,
                        maxLines: 1,
                        enabled: !cubit.loginLoader,
                        onFieldSubmitted: (value) => cubit.tryToLogin(context),
                        controller: cubit.passwordController,
                        hintText: "مثال : ",
                        suffixIconWidget: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 12.h,
                          ),
                          child: InkWell(
                            onTap: () => cubit.changeVisibility(),
                            child: SvgPicture.asset(MyImages.eyeOff),
                          ),
                        ),
                        validator: customValidation,
                      );
                    },
                  ),
                  153.ph,
                  CustomElevatedButton(
                    text: "بدأ الإستخدام",
                    onPressed: cubit.loginLoader
                        ? () {}
                        : () {
                            cubit.tryToLogin(context);
                          },
                    height: 48.h,
                    width: 343.w,
                    color: MainColors.primary,
                    radius: 16.r,
                    child: cubit.loginLoader
                        ? const CircularProgressIndicator.adaptive().center()
                        : null,
                  ),
                  24.ph,
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "ليس لديك حساب..!  ",
                        style: MainTextStyle.mediumTextStyle(
                          color: MainColors.onSurfaceSecondary,
                          fontSize: 12,
                        ),
                        children: [
                          TextSpan(
                            text: "إنشاء حساب جديد",
                            style: MainTextStyle.boldTextStyle(
                              fontSize: 12,
                              color: MainColors.primary,
                            ),
                            recognizer: TapGestureRecognizer()..onTap = () {},
                          ),
                        ],
                      ),
                    ),
                  ),
                  24.ph,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
