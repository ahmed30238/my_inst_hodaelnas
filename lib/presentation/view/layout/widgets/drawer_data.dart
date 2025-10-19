import 'package:eazifly/core/extensions/context.dart';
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
List<DrawerListTileModel> darawerManagementItemList(BuildContext context) {
  final lang = context.loc!;
  return [
    DrawerListTileModel(
      iconWidget: SvgPicture.asset(
        MyImages.drawerBag,
        colorFilter: ColorFilter.mode(MainColors.onSecondary, BlendMode.srcIn),
      ),
      lables: lang.programs,
    ),
    DrawerListTileModel(
      iconWidget: SvgPicture.asset(
        MyImages.drawerProfile2User,
        colorFilter: ColorFilter.mode(MainColors.onSecondary, BlendMode.srcIn),
      ),
      lables: lang.students,
    ),
    DrawerListTileModel(
      iconWidget: SvgPicture.asset(MyImages.drawerBook),
      lables: lang.examsAssignments,
    ),
    DrawerListTileModel(
      iconWidget: SvgPicture.asset(MyImages.drawerComm),
      lables: lang.community,
    ),
  ];
}

List<DrawerListTileModel> darawerControlList(BuildContext context) {
  final lang = context.loc!;
  return [
    DrawerListTileModel(
      iconWidget: SvgPicture.asset(MyImages.drawerCalender),
      lables: lang.schedule,
    ),
    DrawerListTileModel(
      iconWidget: SvgPicture.asset(MyImages.drawerStatusUp),
      lables: lang.statistics,
    ),
    DrawerListTileModel(
      iconWidget: SvgPicture.asset(MyImages.drawerImprove),
      lables: lang.improvement,
    ),
  ];
}

List<DrawerListTileModel> personalPanelList(BuildContext context) {
  final lang = context.loc!;
  return [
    DrawerListTileModel(
      iconWidget: SvgPicture.asset(MyImages.drawerSett),
      lables: lang.settings,
    ),
    DrawerListTileModel(
      iconWidget: SvgPicture.asset(MyImages.drawerProfile),
      lables: lang.accountInformation,
    ),
  ];
}

