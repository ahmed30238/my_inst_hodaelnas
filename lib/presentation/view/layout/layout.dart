import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/layout/layout_cubit.dart';
import 'package:eazifly/presentation/controller/layout/layout_state.dart';
import 'package:eazifly/presentation/view/layout/widgets/appbar_static_mode.dart';
import 'package:eazifly/presentation/view/layout/widgets/bottom_nav_bar.dart';
import 'package:eazifly/presentation/view/layout/widgets/drawer.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Layout extends StatelessWidget {
  const Layout({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LayoutCubit, LayoutState>(
      builder: (context, state) {
        var cubit = LayoutCubit.get(context);
        return Scaffold(
          backgroundColor: MainColors.white,
          bottomNavigationBar: AppBottomNavBar(cubit: cubit),
          drawer: const CustomDrawer(),
          appBar: cubit.index == 0
              ? MainAppBar(
                  rightNoification: true,
                  showBadge: false,
                  // HomeNotificationCubit.get(context)
                  //         .notifications[0]
                          // .read ??
                      // false,
                  onNotificationTap: () => Navigator.pushNamed(
                    context,
                    RoutePaths.homeNotificationView,
                  ),
                )
              : MainAppBar(
                  rightNoification: false,
                  isCentered: false,
                  leadingTitle: appBarModel[cubit.index].mainTitle,
                  customactions: [
                    9.pw,
                    InkWell(
                      onTap: () {
                        if (cubit.index == 2) {
                          Navigator.pushNamed(
                              context, RoutePaths.chatsViewPath);
                        }
                      },
                      child: AppbarIconWidget(
                        iconWidget: SvgPicture.asset(
                          layoutAppbarActionIcons[cubit.index],
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ),
                    16.pw,
                  ],
                ),
          body: cubit.screens[cubit.index],
        );
      },
    );
  }
}
