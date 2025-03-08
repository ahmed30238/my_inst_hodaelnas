import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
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
                )
              : MainAppBar(
                  rightNoification: false,
                  isCentered: false,
                  leadingTitle: appBarModel[cubit.index].mainTitle,
                  customactions: [
                    9.pw,
                    AppbarIconWidget(
                      iconWidget: SvgPicture.asset(
                        MyImages.notification,
                        fit: BoxFit.scaleDown,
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










       // if (value == 3) {
              //   cubit.incrementTapCounter();
              //   if (cubit.tapCounter >= 2) {
              //     showModalBottomSheet(
              //       context: context,
              //       builder: (context) => CustomBottomSheetDesign(
              //         radius: 8.r,
              //         height: 552.h,
              //         widget: ListView(
              //           padding: EdgeInsets.symmetric(
              //             horizontal: 16.w,
              //             vertical: 16.h,
              //           ),
              //           children: [
              //             8.ph,
              //             SizedBox(
              //               height: 45.h,
              //               width: 343.w,
              //               child: Align(
              //                 alignment: Alignment.topCenter,
              //                 child: Text(
              //                   "تقرير المعلم عن المحاضرة",
              //                   style: MainTextStyle.boldTextStyle(
              //                     fontSize: 15,
              //                     color: MainColors.blackText,
              //                   ),
              //                 ),
              //               ),
              //             ),
              //             ...List.generate(
              //               3,
              //               (index) => TitledFormFieldItem(
              //                 titleText: "سؤال1",
              //                 formfieldHintText: "مثال1",
              //                 iconWidget: 0.ph,
              //                 maxLines: index == 2 ? 4 : 1,
              //               ),
              //             ),
              //           ],
              //         ),
              //       ),
              //     );
              //   }
              // } else {
              //   cubit.tapCounter = 0;
              // }