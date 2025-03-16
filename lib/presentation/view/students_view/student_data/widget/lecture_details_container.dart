import 'package:eazifly/core/component/horizntal_divider.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/lecture_container_downside.dart';
import 'package:eazifly/presentation/view/students_view/student_data/widget/lecture_container_upperside.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LectureDetailsContainer extends StatelessWidget {
  final bool? isNextLect;
  const LectureDetailsContainer({
    super.key,
    this.isNextLect = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      height: 108.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        color: MainColors.veryLightGrayFormField,
        border: Border.all(
          color: MainColors.formFieldGrayBorderColor,
        ),
      ),
      child: Column(
        children: [
          LectureDetailsContainerUpperSide(
            isNextLect: isNextLect,
          ),
          const CustomHorizontalDivider(),
          10.ph,
          LectureDetailsContainerDownSide(
            isNextLect: isNextLect,
          ),
        ],
      ),
    );
  }
}






