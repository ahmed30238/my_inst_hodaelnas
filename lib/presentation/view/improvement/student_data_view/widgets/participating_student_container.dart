import 'package:eazifly/core/component/avatar_image.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/program_details_controller/program_details_cubit.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/nested_avatar_with_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
                      "cubit": cubit,
                      "programId": programId,
                    },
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
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) => cubit.getProgramDetailsLoader
                ? const CircularProgressIndicator()
                : () {
                    final programData = cubit.getProgramDetailsEntities?.data;
                    final studentCount = programData?.numberOfStudents ?? 0;
                    final users = programData?.users ?? [];

                    if (studentCount == 0) {
                      return const Text("لا يوجد طلاب");
                    }

                    if (studentCount == 1 && users.isNotEmpty) {
                      return Row(
                        children: [
                          AvatarImage(
                            imageUrl: users.first.image ?? "",
                            height: 25.h,
                            width: 25.w,
                            shape: BoxShape.circle,
                          ),
                          Text(
                            users.first.name ?? "طالب غير معروف",
                            style: MainTextStyle.boldTextStyle(fontSize: 16),
                          ),
                        ],
                      );
                    }
                    return NestedAvatarWithText(
                      studentCount: studentCount,
                      studentImage: users
                          .map((e) => e.image ?? "img")
                          .where((image) => image.isNotEmpty)
                          .toList(),
                    );
                  }(),
          ),
        ],
      ),
    );
  }
}
