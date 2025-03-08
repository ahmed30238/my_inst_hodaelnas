import 'package:eazifly/core/component/image_conainer.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/improvement/improvement_cubit.dart';
import 'package:eazifly/presentation/controller/improvement/improvement_state.dart';
import 'package:eazifly/presentation/view/improvement/widget/adaptive_checkbox.dart';
import 'package:eazifly/presentation/view/improvement/widget/dumy_data.dart';
import 'package:eazifly/presentation/view/improvement/widget/teacher_program_details_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CheckedBoxTeacherProgramContainer extends StatelessWidget {
  final int index;
  const CheckedBoxTeacherProgramContainer({
    super.key,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        BlocBuilder<ImprovementCubit, ImprovementState>(
          builder: (context, state) {
            var cubit = ImprovementCubit.get(context);
            return AdaptiveCheckBox(
              onChanged: (p0) {
                cubit.changeCheckBoxVal(index);
              },
              value: cubit.checked[index],
            );
          },
        ),
        2.pw,
        Material(
          elevation: 3.r,
          clipBehavior: Clip.antiAliasWithSaveLayer,
          borderRadius: BorderRadius.circular(16.r),
          color: MainColors.white,
          child: Container(
            height: 146.h,
            width: 311.w,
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
      ],
    );
  }
}
