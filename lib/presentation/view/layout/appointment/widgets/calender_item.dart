import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/appointements/appintments_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CalenderTimeTableItem extends StatelessWidget {
  final int index;
  final bool isSelected;
  const CalenderTimeTableItem({
    super.key,
    required this.isSelected,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = AppointmentsCubit.get(context);

    return InkWell(
      onTap: () {
        cubit.changCalenderIndex(index);
        cubit.getSessionsByDate(
          date: cubit.next7Days[index].toString().substring(0, 11),
        );
      },
      child: Container(
        height: 52.h,
        width: 49.w,
        decoration: BoxDecoration(
          color: isSelected ? MainColors.surface : MainColors.transparent,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              cubit.next7DayNames[index].substring(0, 3),
              style: MainTextStyle.boldTextStyle(
                fontSize: 12,
                color: isSelected ? MainColors.primary : MainColors.onSecondary,
              ),
            ),
            2.ph,
            Text(
              "${cubit.next7Days[index].day}",
              style: MainTextStyle.boldTextStyle(
                fontSize: 14,
                color: isSelected ? MainColors.primary : MainColors.onSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
