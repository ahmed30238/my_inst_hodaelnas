import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/schedule/working_schedule_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ScheduleDayItem extends StatelessWidget {
  final String dayText;
  final bool? noDates;
  final int dayIndex;
  const ScheduleDayItem({
    super.key,
    required this.dayText,
    this.noDates = false,
    required this.dayIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(top: noDates! ? 0 : 10.h),
          child: SizedBox(
            width: 50.w,
            child: Text(
              dayText,
              style: MainTextStyle.boldTextStyle(
                fontSize: 15,
                color: MainColors.blackText,
              ),
            ),
          ),
        ),
        8.pw,
        noDates!
            ? Text(
                "لا يوجد مواعيد",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                  color: MainColors.blueTextColor,
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  WorkingScheduleCubit.get(context)
                      .dayAppointmentList[dayIndex]
                      .length,
                  (index) => WorkingScheduleCubit.get(context)
                      .dayAppointmentList[dayIndex][index],
                ),
              ),
      ],
    );
  }
}
