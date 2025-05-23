import 'dart:convert';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/titled_form_field.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/data/models/login_model.dart';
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
                  controller: TextEditingController(text: loginData.nameAr),
                  formfieldHintText: "محمد عصام المليجي",
                  titleText: "إسم المستخدم بالعربية",
                ),
                16.ph,
                TitledFormFieldItem(
                  titleText: "إسم المستخدم بالإنجليزية",
                  formfieldHintText: "",
                  formfieldEnText: loginData.nameEn,
                ),
                16.ph,
                TitledFormFieldItem(
                  titleText: "البريد الالكتروني",
                  formfieldHintText: "",
                  formfieldEnText: "${loginData.phone}",
                  iconWidget: const Icon(
                    Icons.done_all_outlined,
                    color: MainColors.blueMoreTextColor,
                  ),
                ),
                16.ph,
                const TitledFormFieldItem(
                  titleText: "كلمة المرور القديمة",
                  iconWidget: Icon(
                    Icons.done_all_outlined,
                    color: MainColors.blueMoreTextColor,
                  ),
                  formfieldHintText: "*****",
                ),
                16.ph,
                const TitledFormFieldItem(
                  titleText: "كلمة المرور الجديدة",
                  iconWidget: Icon(
                    Icons.done_all_outlined,
                    color: MainColors.blueMoreTextColor,
                  ),
                  formfieldHintText: "*****",
                ),
                16.ph,
                const TitledFormFieldItem(
                  titleText: " تأكيد كلمة المرور",
                  iconWidget: Icon(
                    Icons.done_all_outlined,
                    color: MainColors.blueMoreTextColor,
                  ),
                  formfieldHintText: "*****",
                ),
              ],
            ),
          ),
          40.ph,
          CustomElevatedButton(
            text: "تعديل",
            onPressed: () {},
            color: MainColors.blueTextColor,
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
