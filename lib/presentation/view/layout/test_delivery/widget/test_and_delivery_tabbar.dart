import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/test_delivery/tests_and_delivery_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TestAndDeliveryTabBar extends StatelessWidget {
  const TestAndDeliveryTabBar({
    super.key,
    required this.cubit,
  });

  final TestsAndDeliveryCubit cubit;

  @override
  Widget build(BuildContext context) {
    var lang = context.loc!;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      decoration: BoxDecoration(
        color: MainColors.surface,
        borderRadius: 25.cr,
      ),
      height: 44.h,
      width: 343.w,
      child: TabBar(
        controller: cubit.controller,
        onTap: (value) {
          cubit.controller.animateTo(value);
          cubit.changeTapbarIndex(value);
        },
        dividerColor: Colors.transparent,
        unselectedLabelStyle: const TextStyle(color: Colors.black),
        labelColor: Colors.white,
        isScrollable: false,
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 4.h),
        indicatorColor: Colors.red,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: MainColors.primary,
          borderRadius: 25.cr,
        ),
        tabs: [
          Text(
            lang.exams,
            style: MainTextStyle.boldTextStyle(
              fontSize: 15,
              color: cubit.controller.index == 0
                  ? MainColors.background
                  : MainColors.onSecondary,
            ),
          ),
          Text(
            lang.assignments,
            style: MainTextStyle.boldTextStyle(
              fontSize: 15,
              color: cubit.controller.index == 1
                  ? MainColors.background
                  : MainColors.onSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
