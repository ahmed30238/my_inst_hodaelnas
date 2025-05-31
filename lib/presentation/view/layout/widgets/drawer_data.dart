import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';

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
      colorFilter:
          const ColorFilter.mode(MainColors.blackText, BlendMode.srcIn),
    ),
    lables: "البرامج",
  ),
  DrawerListTileModel(
      iconWidget: SvgPicture.asset(
        MyImages.drawerProfile2User,
        colorFilter:
            const ColorFilter.mode(MainColors.blackText, BlendMode.srcIn),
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
