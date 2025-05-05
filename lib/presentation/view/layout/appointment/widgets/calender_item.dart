import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/appointements/appintments_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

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

    final next7Days = getNext7Days();
    final next7DayNames = getNext7DayNames();
    return InkWell(
      onTap: () {
        cubit.changCalenderIndex(index);
        cubit.getSessionsByDate(
          date: next7Days[index].toString().substring(
                0,
                11,
              ),
        );
      },
      child: Container(
        height: 52.h,
        width: 49.w,
        decoration: BoxDecoration(
          color:
              isSelected ? MainColors.lightblue : MainColors.transparentColor,
          borderRadius: BorderRadius.circular(
            8.r,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              next7DayNames[index].substring(0, 3),
              style: GoogleFonts.tajawal().copyWith(
                fontSize: 11,
                color: isSelected
                    ? MainColors.blueTextColor
                    : MainColors.blackText,
                fontWeight: FontWeight.w700,
              ),
            ),
            2.ph,
            Text(
              "${next7Days[index].day}",
              style: GoogleFonts.tajawal().copyWith(
                fontSize: 14,
                color: isSelected
                    ? MainColors.blueTextColor
                    : MainColors.blackText,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
