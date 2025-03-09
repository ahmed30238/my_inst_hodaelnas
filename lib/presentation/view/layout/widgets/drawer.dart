import 'package:dartz/dartz.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/layout/layout_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: MainColors.white,
      width: 236.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: 66.w,
              right: 16.w,
              bottom: 16.h,
            ),
            child: Row(
              children: [
                Container(
                  width: 32.w,
                  height: 32.h,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(
                        "assets/images/gradstud.png",
                      ),
                    ),
                    // color: Colors.amber,
                  ),
                ),
                12.pw,
                Text(
                  "ياسر عبدالرحمن",
                  style: MainTextStyle.boldTextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
          Container(
            width: 236.w,
            height: 2.h,
            color: MainColors.lightGray,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: Text(
              "الإدارات",
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.grayTextColors,
              ),
            ),
          ),
          4.ph,
          ...List.generate(
            darawerManagementItemList.length,
            (index) => InkWell(
              onTap: () {
                if (index == 2) {
                  LayoutCubit.get(context)
                      .changeIndex(1); // test&deivery screen
                } else if (index == 3) {
                  LayoutCubit.get(context).changeIndex(2); // community
                }
                Navigator.pushNamed(
                  context,
                  managementRoutePaths[index],
                );
              },
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                  vertical: index == 0 ? 12.h : 12.h,
                ),
                child: CustomDrawerWidget(
                  model: darawerManagementItemList[index],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: Text(
              "لوحة التحكم",
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.grayTextColors,
              ),
            ),
          ),
          ...List.generate(
            darawerControlList.length,
            (index) => InkWell(
              onTap: () {
                index == 0
                    ? LayoutCubit.get(context).changeIndex(3)
                    : Println('s');
                Navigator.pushNamed(
                  arguments: index,
                  context,
                  index == 0
                      ? RoutePaths.layoutPath
                      : index == 1
                          ? RoutePaths.statisticsPath
                          : RoutePaths.improvementPath,
                );
              },
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                  vertical: index == 0 ? 12.h : 12.h,
                ),
                child: CustomDrawerWidget(
                  model: darawerControlList[index],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: Text(
              "بيانات شخصية",
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.grayTextColors,
              ),
            ),
          ),
          ...List.generate(
            personalPanelList.length,
            (index) => InkWell(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  index == 0
                      ? RoutePaths.settingsPath
                      : RoutePaths.accountDataPath,
                );
              },
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 24.w,
                  vertical: index == 0 ? 12.h : 12.h,
                ),
                child: CustomDrawerWidget(
                  model: personalPanelList[index],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CustomDrawerWidget extends StatelessWidget {
  final DrawerListTileModel model;
  const CustomDrawerWidget({
    required this.model,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        model.iconWidget,
        8.pw,
        Text(
          model.lables,
          style: MainTextStyle.boldTextStyle(
            fontSize: 14,
            color: const Color(
              0xff07070D,
            ),
          ),
        ),
      ],
    );
  }
}

class DrawerListTileModel {
  final Widget iconWidget;
  final String lables;

  DrawerListTileModel({required this.iconWidget, required this.lables});
}

var managementRoutePaths = [
  RoutePaths.programsViewPath,
  RoutePaths.studentPath,
  RoutePaths.layoutPath,
  RoutePaths.layoutPath,
];

List<DrawerListTileModel> darawerManagementItemList = [
  DrawerListTileModel(
    iconWidget: SvgPicture.asset(
      MyImages.drawerBag,
      color: MainColors.blackText,
    ),
    lables: "البرامج",
  ),
  DrawerListTileModel(
      iconWidget: SvgPicture.asset(
        MyImages.drawerProfile2User,
        color: MainColors.blackText,
      ),
      lables: "الطلاب"),
  DrawerListTileModel(
      iconWidget: SvgPicture.asset(MyImages.drawerBook),
      lables: "الإختبارات و التسليمات"),
  DrawerListTileModel(
      iconWidget: SvgPicture.asset(MyImages.drawerComm), lables: "مجتمعنا"),
];
List<DrawerListTileModel> darawerControlList = [
  DrawerListTileModel(
      iconWidget: SvgPicture.asset(MyImages.drawerCalender),
      lables: "المواعيد"),
  DrawerListTileModel(
      iconWidget: SvgPicture.asset(MyImages.drawerStatusUp),
      lables: "الإحصائيات"),
  DrawerListTileModel(
    iconWidget: SvgPicture.asset(MyImages.drawerImprove),
    lables: "تحسين",
  ),
];
List<DrawerListTileModel> personalPanelList = [
  DrawerListTileModel(
      iconWidget: SvgPicture.asset(MyImages.drawerSett), lables: "الإعدادات"),
  DrawerListTileModel(
      iconWidget: SvgPicture.asset(MyImages.drawerProfile),
      lables: "بيانات الحساب"),
];
