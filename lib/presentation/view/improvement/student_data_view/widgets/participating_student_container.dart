import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/program_details_controller/program_details_cubit.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/nested_avatar_with_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ParticpatingStudentContainer extends StatelessWidget {
  final int programId;
  const ParticpatingStudentContainer({
    super.key,
    required this.programId,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = ProgramDetailsCubit.get(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      height: 108.h,
      width: 343.w,
      decoration: BoxDecoration(
        color: MainColors.veryLightGrayFormField,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          12.ph,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "الطلاب المشتركين",
                style: MainTextStyle.boldTextStyle(
                  fontSize: 14,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    RoutePaths.viewAllStudents,
                    arguments: {
                      "cubit" : cubit,
                      "programId" : programId,
                    }
                  );
                },
                child: Text(
                  "عرض الكل",
                  style: MainTextStyle.boldTextStyle(
                    fontSize: 12,
                    color: MainColors.blueTextColor,
                  ),
                ),
              ),
            ],
          ),
          12.ph,
          const NestedAvatarWithText(),
        ],
      ),
    );
  }
}
