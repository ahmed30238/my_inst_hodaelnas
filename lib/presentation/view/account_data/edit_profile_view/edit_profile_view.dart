import 'dart:developer';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/settings/accountdata_cubit.dart';
import 'package:eazifly/presentation/view/account_data/widgets/profile_image_widget.dart';
import 'package:eazifly/presentation/view/account_data/widgets/user_name_text.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../controller/settings/accountdata_state.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  @override
  void initState() {
    super.initState();
    log(
      "${AccountDataCubit.get(context).showInstructorProfileEntities?.data?.email}",
    );
  }

  @override
  Widget build(BuildContext context) {
    var cubit = AccountDataCubit.get(context);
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
                          isEditable: true,
                          image: loginData?.image ?? "",
                          onEditTap: () {
                            cubit.pickProfileImageFroGallery();
                          },
                        );
                      },
                    ),
                  ),
                  18.ph,
                  UserNameText(name: loginData?.nameEn ?? ""),
                  32.ph,
                  TitledFormFieldItem(
                    iconWidget: 0.ph,
                    controller: cubit.nameArController,
                    validator: customValidation,
                    formfieldHintText: "محمد عصام المليجي",
                    titleText: "إسم المستخدم بالعربية",
                  ),
                  16.ph,
                  TitledFormFieldItem(
                    iconWidget: 0.ph,
                    titleText: "إسم المستخدم بالإنجليزية",
                    validator: customValidation,
                    formfieldHintText: "",
                    controller: cubit.nameEnController,
                    // formfieldEnText: data.nameEn,
                  ),
                  16.ph,
                  TitledFormFieldItem(
                    titleText: "رقم التليفون",
                    controller: cubit.phoneController,
                    validator: customValidation,
                    formfieldHintText: "",
                    // formfieldEnText: "${data.phone}",
                    iconWidget: 0.ph,
                  ),
                  16.ph,
                  TitledFormFieldItem(
                    titleText: "whats app",
                    controller: cubit.whatsAppController,
                    validator: customValidation,
                    formfieldHintText: "",
                    // formfieldEnText: "${data.phone}",
                    iconWidget: 0.ph,
                  ),
                  16.ph,
                  TitledFormFieldItem(
                    titleText: "age",
                    formfieldHintText: "",
                    controller: cubit.ageController,
                    validator: customValidation,
                    // formfieldEnText: "${data.phone}",
                    iconWidget: 0.ph,
                  ),
                  16.ph,
                  TitledFormFieldItem(
                    titleText: "email",
                    formfieldHintText: "",
                    controller: cubit.emailController,
                    validator: customValidation,
                    iconWidget: 0.ph,
                  ),
                  16.ph,
                  TitledFormFieldItem(
                    titleText: "reason",
                    formfieldHintText: "",
                    controller: cubit.reasonController,
                    validator: customValidation,
                    iconWidget: 0.ph,
                  ),
                  16.ph,
                  TitledFormFieldItem(
                    titleText: "address",
                    validator: customValidation,
                    formfieldHintText: "",
                    controller: cubit.addressController,
                    iconWidget: 0.ph,
                  ),
                ],
              ),
            ),
          ),
          40.ph,
          BlocConsumer(
            bloc: cubit,
            listener: (context, state) {
              if (state is UpdateProfileSuccessState) {
                delightfulToast(
                  context: context,
                  message: "تم تحديث البيانات بنجاح",
                );
              }
            },
            builder: (context, state) => CustomElevatedButton(
              text: "تعديل",
              onPressed: cubit.updateProfileLoader
                  ? () {}
                  : () {
                      cubit.updateProfile(context: context);
                    },
              color: MainColors.primary,
              radius: 16.r,
              height: 48.h,
              width: 343.w,
              child: cubit.updateProfileLoader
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
