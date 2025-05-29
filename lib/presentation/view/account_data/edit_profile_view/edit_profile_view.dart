import 'dart:convert';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/data/models/auth/login_model.dart';
import 'package:eazifly/presentation/controller/settings/accountdata_cubit.dart';
import 'package:eazifly/presentation/view/account_data/widgets/profile_image_widget.dart';
import 'package:eazifly/presentation/view/account_data/widgets/user_name_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';

class EditProfile extends StatefulWidget {
  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  late LoginDataModel loginData;
  @override
  void initState() {
    loginData = LoginDataModel.fromJson(
      jsonDecode(
        GetStorage().read(StorageEnum.loginModel.name),
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var cubit = AccountdataCubit.get(context);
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
                    builder: (context, state) => ProfileImageWidget(
                      decorationImage: DecorationImage(
                        fit: BoxFit.cover,
                        image: cubit.profileImage != null
                            ? FileImage(
                                cubit.profileImage!,
                              )
                            : NetworkImage(
                                loginData.image ?? " ",
                              ),
                      ),
                      onEditTap: () {
                        cubit.pickProfileImageFroGallery();
                      },
                    ),
                  ),
                  18.ph,
                  UserNameText(name: loginData.nameEn ?? ""),
                  32.ph,
                  TitledFormFieldItem(
                    controller: cubit.nameArController,
                    validator: customValidation,
                    formfieldHintText: "محمد عصام المليجي",
                    titleText: "إسم المستخدم بالعربية",
                  ),
                  16.ph,
                  TitledFormFieldItem(
                    titleText: "إسم المستخدم بالإنجليزية",
                    validator: customValidation,
                    formfieldHintText: "",
                    controller: cubit.nameEnController,
                    // formfieldEnText: loginData.nameEn,
                  ),
                  16.ph,
                  TitledFormFieldItem(
                    titleText: "رقم التليفون",
                    controller: cubit.phoneController,
                    validator: customValidation,
                    formfieldHintText: "",
                    // formfieldEnText: "${loginData.phone}",
                    iconWidget: 0.ph,
                  ),
                  16.ph,
                  TitledFormFieldItem(
                    titleText: "whats app",
                    controller: cubit.whatsAppController,
                    validator: customValidation,
                    formfieldHintText: "",
                    // formfieldEnText: "${loginData.phone}",
                    iconWidget: 0.ph,
                  ),
                  16.ph,
                  TitledFormFieldItem(
                    titleText: "age",
                    formfieldHintText: "",
                    controller: cubit.ageController,
                    validator: customValidation,
                    // formfieldEnText: "${loginData.phone}",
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
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) => CustomElevatedButton(
              text: "تعديل",
              onPressed: cubit.updateProfileLoader
                  ? () {}
                  : () {
                      cubit.updateProfile();
                    },
              color: MainColors.blueTextColor,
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
