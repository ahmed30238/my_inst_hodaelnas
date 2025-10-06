import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/network/handle_token.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/settings/accountdata_cubit.dart';
import 'package:eazifly/presentation/view/account_data/widgets/profile_image_widget.dart';
import 'package:eazifly/presentation/view/account_data/widgets/user_name_text.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AccountData extends StatelessWidget {
  const AccountData({super.key});

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    AccountdataCubit cubit = AccountdataCubit.get(context);
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        onLeadinTap: () => Navigator.pop(context),
        mainTitle: lang.accountInfo,
        leadingText: lang.settings,
        isCenterTitle: true,
        customAction: [
          InkWell(
            onTap: () {
              Navigator.pushNamed(
                arguments: cubit,
                context,
                RoutePaths.editProfile,
              );
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: const AppbarIconWidget(iconWidget: Icon(Icons.edit)),
            ),
          ),
        ],
        leadingIcon: Icons.arrow_back_ios,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              children: [
                24.ph,
                Center(
                  child: BlocBuilder(
                    bloc: cubit,
                    builder: (context, state) {
                      if (cubit.profileImage != null) {
                        return GestureDetector(
                          onTap: () {
                            cubit.pickProfileImageFroGallery();
                          },
                          child: Container(
                            width: 100.w,
                            height: 100.h,
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.grey.shade300,
                                width: 2.w,
                              ),
                            ),
                            child: Image.file(
                              cubit.profileImage!,
                              fit: BoxFit.cover,
                              width: 100.w,
                              height: 100.h,
                            ),
                          ),
                        );
                      }
                      return ProfileImageWidget(
                        isEditable: false,
                        image: loginData?.image ?? "",
                        onEditTap: () {},
                      );
                    },
                  ),
                ),
                18.ph,
                UserNameText(name: loginData?.nameEn ?? ""),
                32.ph,
                TitledFormFieldItem(
                  enabled: false,
                  iconWidget: 0.ph,
                  controller: TextEditingController(text: loginData?.nameAr),
                  formfieldHintText: "محمد عصام المليجي",
                  titleText: lang.usernameAr,
                ),
                16.ph,
                TitledFormFieldItem(
                  enabled: false,
                  iconWidget: 0.ph,
                  titleText: lang.usernameEn,
                  formfieldHintText: "",
                  formfieldEnText: loginData?.nameEn,
                ),
                16.ph,
                TitledFormFieldItem(
                  enabled: false,
                  titleText: lang.email,
                  formfieldHintText: "",
                  formfieldEnText: "${loginData?.phone}",
                  iconWidget: Icon(
                    Icons.done_all_outlined,
                    color: MainColors.secondaryDark,
                  ),
                ),
                // 16.ph,
                // const TitledFormFieldItem(
                //   enabled: false,
                //   titleText: "كلمة المرور",
                //   iconWidget: Icon(
                //     Icons.done_all_outlined,
                //     color: MainColors.blueMoreTextColor,
                //   ),
                //   formfieldHintText: "Ahmed@gmail.com",
                // ),
              ],
            ),
          ),
          40.ph,
          CustomElevatedButton(
            text: lang.logout,
            onPressed: () async {
              showDialog(
                context: context,
                builder: (context) => AlertDialog.adaptive(
                  actions: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomElevatedButton(
                          text: lang.yes,
                          color: MainColors.error,
                          width: 110.w,
                          radius: 16.r,
                          onPressed: () async {
                            await TokenUtil.clearToken().then((value) {
                              if (!context.mounted) {
                                return;
                              }
                              Navigator.pushNamedAndRemoveUntil(
                                context,
                                RoutePaths.loginPath,
                                (route) => false,
                              );
                            });
                          },
                        ),
                        CustomElevatedButton(
                          radius: 16.r,
                          text: lang.no,
                          width: 110.w,
                          color: MainColors.success,
                          onPressed: () {
                            back(context);
                          },
                        ),
                      ],
                    ),
                  ],
                  title: Text(
                    lang.logoutConfirmation,
                    style: MainTextStyle.boldTextStyle(fontSize: 18),
                  ),
                ),
              );
            },
            color: MainColors.primary,
            radius: 16.r,
            height: 48.h,
            width: 343.w,
          ),
          32.ph,
        ],
      ),
    );
  }
}
