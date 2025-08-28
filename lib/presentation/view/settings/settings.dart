import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/component/prefix_search_form_field.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/layout/widgets/drawer.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:eazifly/presentation/view/settings/widgets/dummy_data.dart';
import 'package:eazifly/presentation/view/settings/widgets/setting_item_widget.dart';
import 'package:eazifly/presentation/view/student_chosen_answer/view/widgets/persona_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SettingsView extends StatelessWidget {
  SettingsView({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;
    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      backgroundColor: Colors.white,
      appBar: CustomAppBar(
        onLeadinTap: () => _scaffoldKey.currentState!.openDrawer(),
        mainTitle: lang.settings,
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
           CustomTextFormField(
            hintText: lang.searchHint,
            prefixIconWidget: PrefixSearchFormField(),
          ),
          20.ph,
          PersonaListTile(
            subTitleTextStyle: MainTextStyle.regularTextStyle(
                fontSize: 12, color: MainColors.onSurfaceSecondary),
            imageContainerHeight: 48.h,
            imageContainerWidth: 48.w,
            titleFontSize: 16,
            title: loginData?.nameAr ?? "",
            image: loginData?.image,
            subTitleText: loginData?.phone,
            // model: model[0],
          ),
          24.ph,
          ...List.generate(
            settingsItemsList(context).length,
            (index) => InkWell(
              onTap: index == 5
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
                  model: settingsItemsList(context)[index],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
