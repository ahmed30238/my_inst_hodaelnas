import 'package:eazifly/core/component/home_appbar.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/layout/layout_cubit.dart';
import 'package:eazifly/presentation/controller/layout/layout_state.dart';
import 'package:eazifly/presentation/view/layout/widgets/drawer.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: cubit.index,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: MainColors.blueTextColor,
            onTap: (value) {
              cubit.changeIndex(value);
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
            },
            items: [
              BottomNavigationBarItem(
                icon: SvgPicture.asset(MyImages.home),
                label: "الرئيسة",
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(MyImages.bookTest),
                label: "الإختبارات",
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(MyImages.community),
                label: "مجتمعنا",
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(MyImages.calender),
                label: "المواعيد",
              ),
            ],
          ),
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

class ContainerParentItem extends StatelessWidget {
  final double? width;
  final double? height;
  final Widget iconWidget;
  const ContainerParentItem({
    required this.iconWidget,
    this.width,
    this.height,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? 40.w,
      height: height ?? 40.h,
      decoration: BoxDecoration(
        color: MainColors.veryLightGrayFormField,
        borderRadius: BorderRadius.circular(
          10.r,
        ),
      ),
      child: iconWidget,
    );
  }
}

class AppBarModel {
  final String mainTitle;
  final String leadingTitle;

  AppBarModel({required this.mainTitle, required this.leadingTitle});
}

List<AppBarModel> appBarModel = [
  AppBarModel(mainTitle: "mainTitle3", leadingTitle: "back"),
  AppBarModel(mainTitle: "الاختبارات والتسليمات", leadingTitle: "back"),
  AppBarModel(mainTitle: "تعديل اسئلة الإختبار", leadingTitle: "عودة"),
  AppBarModel(mainTitle: "المواعيد", leadingTitle: "الاختبارات"),
];
