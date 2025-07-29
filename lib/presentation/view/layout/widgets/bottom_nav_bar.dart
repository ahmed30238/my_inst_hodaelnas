import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/layout/layout_cubit.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.cubit,
  });
  final LayoutCubit cubit;
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      elevation: 0,
      backgroundColor: MainColors.veryLightGrayFormField,
      unselectedItemColor: MainColors.grayTextColors,
      currentIndex: cubit.index,
      type: BottomNavigationBarType.fixed,
      onTap: cubit.changeIndex,
      selectedLabelStyle: MainTextStyle.mediumTextStyle(
        fontSize: 12,
      ),
      selectedItemColor: MainColors.blueTextColor,
      unselectedLabelStyle: MainTextStyle.mediumTextStyle(
        fontSize: 12,
      ),
      items: List.generate(
        cubit.bottomNavigationBarItem.length,
        (index) {
          bool isSelected = cubit.index == index;
          return BottomNavigationBarItem(
            icon: Container(
              width: 50.h,
              height: 28.h,
              decoration: BoxDecoration(
                color: isSelected
                    ? MainColors.lightblue
                    : MainColors.transparentColor,
                borderRadius: BorderRadius.circular(
                  20.r,
                ),
              ),
              child: SvgPicture.asset(
                cubit.bottomNavigationBarItem[index].icon,
                colorFilter: ColorFilter.mode(
                  isSelected ? MainColors.blueTextColor : Colors.black,
                  BlendMode.srcIn,
                ),
              ),
            ),
            label: cubit.bottomNavigationBarItem[index].label,
          );
        },
      ),
    );
  }
}
