import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/improvement/improvement_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTabBar extends StatelessWidget {
  const CustomTabBar({
    super.key,
    required this.cubit,
  });

  final ImprovementCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: MainColors.veryLightGrayFormField,
      width: double.infinity,
      height: 52.h,
      child: TabBar(
        padding: EdgeInsets.only(left: 150.w),
        indicatorSize: TabBarIndicatorSize.label,
        controller: cubit.controller,
        isScrollable: false,
        indicatorColor: MainColors.blueTextColor,
        tabs: [
          SizedBox(
            width: 88.w,
            child: Center(
              child: Text(
                "تقارير الإشراف",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                  color: cubit.controller.index == 0
                      ? MainColors.blueTextColor
                      : MainColors.blackText,
                ),
              ),
            ),
          ),
          SizedBox(
            width: 79.w,
            child: Center(
              child: Text(
                "دعم الزملاء",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                  color: cubit.controller.index == 1
                      ? MainColors.blueTextColor
                      : MainColors.blackText,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}