import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CalenderTimeTableItem extends StatelessWidget {
  final bool isSelected;
  const CalenderTimeTableItem({super.key, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52.h,
      width: 49.w,
      decoration: BoxDecoration(
        color: isSelected ? MainColors.lightblue : MainColors.transparentColor,
        borderRadius: BorderRadius.circular(
          8.r,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "سبت",
            style: GoogleFonts.tajawal().copyWith(
              fontSize: 11,
              color:
                  isSelected ? MainColors.blueTextColor : MainColors.blackText,
              fontWeight: FontWeight.w700,
            ),
          ),
          2.ph,
          Text(
            "22",
            style: GoogleFonts.tajawal().copyWith(
              fontSize: 14,
              color:
                  isSelected ? MainColors.blueTextColor : MainColors.blackText,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
