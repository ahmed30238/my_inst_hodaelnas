import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/layout/layout_cubit.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/model/persona_model.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/view/widgets/persona_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        onLeadinTap: () => Navigator.pop(context),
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
        // onLeadinTap: ,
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
            model: model[0],
          ),
          24.ph,
          ...List.generate(
            6,
            (index) => InkWell(
              onTap: () {
                if (index == 1) {
                  LayoutCubit.get(context).changeIndex(3);
                }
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

List<String> settingsScreensPaths = [
  RoutePaths.accountDataPath,
  RoutePaths.workingSchedule,
  RoutePaths.financialTransactionPath,
  RoutePaths.notificationPath,
  RoutePaths.settingsPath,
  RoutePaths.aboutAppPath,
];

class SettingItemWidget extends StatelessWidget {
  final SettingItemModel model;

  const SettingItemWidget({
    super.key,
    required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: SizedBox(
        height: 56.h,
        child: Row(
          children: [
            SvgPicture.asset(
              model.icon,
            ),
            8.pw,
            Text(
              model.label,
              style: MainTextStyle.mediumTextStyle(
                fontSize: 14,
                color: MainColors.blackText,
              ),
            ),
            const Spacer(),
            const Icon(
              Icons.arrow_forward_ios,
              size: 15,
            )
          ],
        ),
      ),
    );
  }
}

class SettingItemModel {
  final String icon;
  final String label;

  SettingItemModel({required this.icon, required this.label});
}

List<SettingItemModel> settingsItemsList = [
  SettingItemModel(icon: MyImages.personal, label: "معلومات الحساب"),
  SettingItemModel(icon: MyImages.drawerImprove, label: "المواعيد"),
  SettingItemModel(icon: MyImages.drawerImprove, label: "المعاملات المالية"),
  SettingItemModel(icon: MyImages.drawerImprove, label: "الاشعارات"),
  SettingItemModel(icon: MyImages.drawerImprove, label: "الاعدادات"),
  SettingItemModel(icon: MyImages.drawerImprove, label: "عن التطبيق"),
];
