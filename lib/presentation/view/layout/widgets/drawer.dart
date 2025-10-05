import 'dart:developer';

import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/layout/layout_cubit.dart';
import 'package:eazifly/presentation/view/layout/widgets/custom_drawer_widget.dart';
import 'package:eazifly/presentation/view/layout/widgets/drawer_data.dart';
import 'package:eazifly/presentation/view/main_page/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  String _getCurrentRouteName(BuildContext context) {
    return ModalRoute.of(context)?.settings.name ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.loc!;
    String currentRoute = _getCurrentRouteName(context);
    return Drawer(
      backgroundColor: MainColors.background,
      width: 236.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 66.w, right: 16.w, bottom: 16.h),
            child: Row(
              children: [
                AvatarImage(
                  imageUrl: loginData?.image,
                  fit: BoxFit.cover,
                  width: 32.w,
                  height: 32.h,
                  shape: BoxShape.circle,
                ),
                12.pw,
                Text(
                  loginData?.nameAr ?? "name",
                  style: MainTextStyle.boldTextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
          Container(
            width: 236.w,
            height: 2.h,
            color: MainColors.surfaceVariant,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: Text(
              lang.managements,
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.onSurfaceSecondary,
              ),
            ),
          ),
          4.ph,
          ...List.generate(darawerManagementItemList(context).length, (index) {
            String targetRoute = managementRoutePaths[index];
            bool isCurrentRoute = currentRoute == targetRoute;

            return InkWell(
              onTap: isCurrentRoute
                  ? () {
                      delightfulToast(
                        message: "انت بالفعل في هذه الصفحة",
                        context: context,
                      );
                    }
                  : () {
                      if (index == 2) {
                        LayoutCubit.get(
                          context,
                        ).changeIndex(1); // test&delivery screen
                      } else if (index == 3) {
                        LayoutCubit.get(context).changeIndex(2); // community
                      }
                      back(context);
                      Navigator.pushNamed(context, managementRoutePaths[index]);
                    },
              child: Container(
                color: isCurrentRoute
                    ? MainColors.surfaceVariant.withValues(alpha: 0.3)
                    : null,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: index == 0 ? 12.h : 12.h,
                  ),
                  child: CustomDrawerWidget(
                    model: darawerManagementItemList(context)[index],
                  ),
                ),
              ),
            );
          }),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: Text(
              lang.controlPanel,
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.onSurfaceSecondary,
              ),
            ),
          ),
          ...List.generate(darawerControlList(context).length, (index) {
            String targetRoute = index == 0
                ? RoutePaths.layoutPath
                : index == 1
                ? RoutePaths.statisticsPath
                : RoutePaths.improvementPath;
            bool isCurrentRoute = currentRoute == targetRoute;

            return InkWell(
              onTap: isCurrentRoute
                  ? () {
                      delightfulToast(
                        message: "انت بالفعل في هذه الصفحة",
                        context: context,
                      );
                    }
                  : () {
                      index == 0
                          ? LayoutCubit.get(context).changeIndex(3)
                          : log("object");
                      Navigator.pushNamed(
                        arguments: index,
                        context,
                        targetRoute,
                      );
                    },
              child: Container(
                color: isCurrentRoute
                    ? MainColors.surfaceVariant.withValues(alpha: 0.3)
                    : null,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: index == 0 ? 12.h : 12.h,
                  ),
                  child: CustomDrawerWidget(
                    model: darawerControlList(context)[index],
                  ),
                ),
              ),
            );
          }),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            child: Text(
              lang.personalData,
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: MainColors.onSurfaceSecondary,
              ),
            ),
          ),
          ...List.generate(personalPanelList(context).length, (index) {
            String targetRoute = index == 0
                ? RoutePaths.settingsPath
                : RoutePaths.accountDataPath;
            bool isCurrentRoute = currentRoute == targetRoute;

            return InkWell(
              onTap: isCurrentRoute
                  ? () {
                      delightfulToast(
                        message: "انت بالفعل في هذه الصفحة",
                        context: context,
                      );
                    }
                  : () {
                      Navigator.pushNamed(context, targetRoute);
                    },
              child: Container(
                color: isCurrentRoute
                    ? MainColors.surfaceVariant.withValues(alpha: 0.3)
                    : null,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: index == 0 ? 12.h : 12.h,
                  ),
                  child: CustomDrawerWidget(
                    model: personalPanelList(context)[index],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
