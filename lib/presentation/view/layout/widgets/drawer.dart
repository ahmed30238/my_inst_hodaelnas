import 'dart:convert';
import 'dart:developer';

import 'package:eazifly/core/enums/storage_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/data/models/auth/login_model.dart';
import 'package:eazifly/presentation/controller/layout/layout_cubit.dart';
import 'package:eazifly/presentation/view/layout/widgets/custom_drawer_widget.dart';
import 'package:eazifly/presentation/view/layout/widgets/drawer_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> {
  late LoginDataModel loginData;
  @override
  void initState() {
    loginData = LoginDataModel.fromJson(
      jsonDecode(GetStorage().read(StorageEnum.loginModel.name)),
    );

    log("${loginData.image}");
    super.initState();
  }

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
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: NetworkImage(
                        loginData.image ?? "",
                      ),
                    ),
                    // color: Colors.amber,
                  ),
                ),
                12.pw,
                Text(
                  loginData.nameAr ?? "name",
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
                back(context);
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
                    : print("object");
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
