import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/students_view/widgets/std_title.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class DetailsRowWidget extends StatelessWidget {
  final String name;
  final String age;
  final String image;
  final String program;
  final String nextAppointment;
  final VoidCallback onTap;

  const DetailsRowWidget({
    super.key,
    required this.onTap,
    required this.age,
    required this.name,
    required this.image,
    required this.nextAppointment,
    required this.program,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          12.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: SizedBox(
              height: 50.h,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   StudentTitle(
                    image: image,
                    name: name,
                    age: age,
                   ),
                  SizedBox(
                    width: 110.w,
                    child: Text(
                      textAlign: TextAlign.center,
                      program,
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 14,
                        color: MainColors.onSecondary,
                      ),
                    ),
                  ),
                  // 20.pw,
                  SizedBox(
                    width: 110.w,
                    child: Text(
                      textAlign: TextAlign.center,
                      nextAppointment,
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 14,
                        color: MainColors.onSecondary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}