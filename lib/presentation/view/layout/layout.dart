import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/home_notification/home_notification_cubit.dart';
import 'package:eazifly/presentation/controller/home_notification/home_notification_state.dart';
import 'package:eazifly/presentation/controller/layout/layout_cubit.dart';
import 'package:eazifly/presentation/controller/layout/layout_state.dart';
import 'package:eazifly/presentation/view/layout/widgets/appbar_static_mode.dart';
import 'package:eazifly/presentation/view/layout/widgets/bottom_nav_bar.dart';
import 'package:eazifly/presentation/view/layout/widgets/drawer.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Layout extends StatefulWidget {
  final int programId;

  const Layout({super.key, required this.programId});

  @override
  State<Layout> createState() => _LayoutState();
}

class _LayoutState extends State<Layout> {
  @override
  void initState() {
    HomeNotificationCubit.get(context).fetchNotifications(isInitial: true);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LayoutCubit, LayoutState>(
      builder: (context, state) {
        var cubit = LayoutCubit.get(context);
        return Scaffold(
          backgroundColor: MainColors.background,
          bottomNavigationBar: SafeArea(
            top: false,
            child: AppBottomNavBar(cubit: cubit),
          ),
          drawer: const CustomDrawer(),
          appBar: cubit.index == 0
              ? PreferredSize(
                  preferredSize: Size.fromHeight(kTextTabBarHeight.h),
                  child:
                      BlocBuilder<HomeNotificationCubit, HomeNotificationState>(
                        builder: (context, state) {
                          bool allNotificationsRead = HomeNotificationCubit.get(
                            context,
                          ).isRead.every((element) => element);
                          return MainAppBar(
                            rightNoification: true,
                            showBadge: !allNotificationsRead,
                            onNotificationTap: () => Navigator.pushNamed(
                              context,
                              RoutePaths.homeNotificationView,
                            ),
                          );
                        },
                      ),
                )
              : PreferredSize(
                  preferredSize: Size.fromHeight(kToolbarHeight.h),
                  child:
                      BlocBuilder<HomeNotificationCubit, HomeNotificationState>(
                        builder: (context, state) {
                          var homeNotificationCubit = HomeNotificationCubit.get(
                            context,
                          );
                          bool allNotificationsRead = homeNotificationCubit
                              .isRead
                              .every((element) => element);
                          return MainAppBar(
                            leadingCustomWidth: 300.w,
                            rightNoification: false,
                            isCentered: false,
                            // showBadge: ,
                            leadingTitle: appBarModel(
                              context,
                            )[cubit.index].mainTitle,
                            customactions: [
                              9.pw,
                              InkWell(
                                onTap: () {
                                  homeNotificationCubit.hasMore = true;
                                  Future.delayed(
                                    const Duration(milliseconds: 100),
                                    () {
                                      if (cubit.index == 2) {
                                        if (!context.mounted) {
                                          return;
                                        }
                                        Navigator.pushNamed(
                                          context,
                                          RoutePaths.chatsViewPath,
                                        );
                                      }
                                    },
                                  );
                                  // if (cubit.index == 1) {}
                                },
                                child: cubit.index == 1
                                    ? CustomNotificationIcon(
                                        showBadge: !allNotificationsRead,
                                        onTap: () {
                                          Navigator.pushNamed(
                                            context,
                                            RoutePaths.homeNotificationView,
                                          );
                                        },
                                      )
                                    : AppbarIconWidget(
                                        iconWidget: SvgPicture.asset(
                                          layoutAppbarActionIcons[cubit.index],
                                          fit: BoxFit.scaleDown,
                                        ),
                                      ),
                              ),
                              16.pw,
                            ],
                          );
                        },
                      ),
                ),
          body: SafeArea(
            bottom: false,
            child: cubit.screens(programId: widget.programId)[cubit.index],
          ),
        );
      },
    );
  }
}
