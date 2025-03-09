import 'package:eazifly/core/component/image_conainer.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/view/improvement/widget/dumy_data.dart';
import 'package:eazifly/presentation/view/improvement/widget/teacher_program_details_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TeacherProgramContainer extends StatelessWidget {
  final double? width;
  final VoidCallback onTap;
  final double? elevation;
  const TeacherProgramContainer({
    super.key,
    this.width,
   required this.onTap,
    this.elevation,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Material(
        elevation:elevation?? 3.r,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        borderRadius: BorderRadius.circular(16.r),
        color: MainColors.white,
        child: Container(
          height: 146.h,
          width: width ?? 311.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(
              width: 1.w,
              color: MainColors.formFieldGrayBorderColor,
            ),
          ),
          child: Column(
            children: [
              // 20.ph, //image top pading
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: SizedBox(
                  height: 60.h,
                  child: Row(
                    children: [
                      // 12.ph,
                      const ImageContainer(),
                      8.pw,
                      Text(
                        'الرياضيات للصف السادس الإبتدائي',
                        style: MainTextStyle.boldTextStyle(
                          color: MainColors.blackText,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Divider(
                thickness: 1,
                color: MainColors.lightGray,
              ),
              SizedBox(
                height: 60.h,
                child: Row(
                  children: List.generate(
                    3,
                    (index) => TeacherProgramDetailsItem(
                      model: teacherProgramDetailsList[index],
                      index: index,
                    ),
                  ),
                ),
              ),
              4.ph,
            ],
          ),
        ),
      ),
    );
  }
}
