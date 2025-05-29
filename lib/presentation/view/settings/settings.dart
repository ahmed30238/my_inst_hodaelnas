import 'dart:convert';

import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/data/models/auth/login_model.dart';
import 'package:eazifly/presentation/view/layout/widgets/drawer.dart';
import 'package:eazifly/presentation/view/settings/widgets/dummy_data.dart';
import 'package:eazifly/presentation/view/settings/widgets/setting_item_widget.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/view/widgets/persona_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_storage/get_storage.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  late final LoginDataModel loginDataModel;
  @override
  initState() {
    loginDataModel = LoginDataModel.fromJson(
      jsonDecode(GetStorage().read(StorageEnum.loginModel.name)),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        onLeadinTap: () => _scaffoldKey.currentState!.openDrawer(),
        mainTitle: "الإعدادات",
        mainTitleFontSize: 18,
        leadingText: "",
        customLeading: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          child: AppbarIconWidget(
            iconWidget: SvgPicture.asset(
              fit: BoxFit.scaleDown,
              MyImages.menu,
            ),
          ),
        ),
        leadingCustomWidth: 60.w,
        leadingIcon: Icons.dangerous,
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          6.ph,
          const CustomTextFormField(
            hintText: "أكتب للبحث",
            prefixIconWidget: PrefixSearchFormField(),
          ),
          20.ph,
          PersonaListTile(
            subTitleTextStyle: MainTextStyle.regularTextStyle(
                fontSize: 12, color: MainColors.grayTextColors),
            imageContainerHeight: 48.h,
            imageContainerWidth: 48.w,
            titleFontSize: 16,
            title: loginDataModel.nameAr ?? "",
            image: loginDataModel.image,
            subTitleText: loginDataModel.phone,
            // model: model[0],
          ),
          24.ph,
          ...List.generate(
            settingsItemsList.length,
            (index) => InkWell(
              onTap: index == 4
                  ? () {}
                  : () {
                      Navigator.pushNamed(
                        context,
                        settingsScreensPaths[index],
                      );
                    },
              child: Padding(
                padding: EdgeInsets.only(bottom: 4.h),
                child: SettingItemWidget(
                  model: settingsItemsList[index],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
