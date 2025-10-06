import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/stars_widget.dart';
import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/images/my_images.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StudentEvaluation extends StatelessWidget {
  final int sessionId;
  final int programId;
  final int userId;

  const StudentEvaluation({
    super.key,
    required this.sessionId,
    required this.programId,
    required this.userId,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = LectureReportCubit.get(context);
    return Column(
      children: [
        46.ph,
        Container(
          width: 299.h,
          height: 79.h,
          decoration: BoxDecoration(
            borderRadius: 12.cr,
            color: MainColors.surface,
            border: Border.all(color: MainColors.primary),
          ),
          child: StarsWidget(
            rating: 5,
            starSize: 40.r,
            onRatingUpdate: (dfdf) {},
          ).center(),
        ),
        20.ph,
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w),
          child: Align(
            alignment: Alignment.centerRight,
            child: Text(
              "سؤال",
              style: MainTextStyle.boldTextStyle(fontSize: 14),
            ),
          ),
        ),
        8.ph,
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          width: 311.h,
          height: 44.h,
          decoration: BoxDecoration(
            borderRadius: 12.cr,
            color: MainColors.inputFill,
            border: Border.all(color: MainColors.surfaceVariant),
          ),
          child: Row(
            children: [
              TextedContainer(text: "اختيار1", height: 26.h, width: 68.w),
              TextedContainer(text: "اختيار1", height: 26.h, width: 68.w),
              const Spacer(),
              SvgPicture.asset(MyImages.arrowDown),
            ],
          ),
        ),
        const Spacer(),
        BlocConsumer(
          bloc: cubit,
          listener: (context, state) {},
          builder: (context, state) {
            bool isLoading =
                cubit.postSessionReportLoader ||
                cubit.postSessionAssignmentLoader;

            return CustomElevatedButton(
              color: MainColors.primary,
              width: 343.w,
              height: 48.h,
              radius: 16.r,
              text: "التالي",
              onPressed: isLoading
                  ? () {}
                  : () async {
                      await cubit.postSessionReport(
                        sessionId: sessionId,
                        programId: programId,
                        userId: userId,
                        context: context,
                      );

                      if (cubit.noAssignment) {
                        if (!isLoading) {
                          if (context.mounted) {
                            Navigator.pushReplacementNamed(
                              context,
                              arguments: sessionId,
                              RoutePaths.lectureView,
                            );
                          }
                        }
                        return;
                      } else {
                        if (context.mounted) {
                          await cubit.postSessionAssignment(
                            sessionId: sessionId,
                            context: context,
                          );
                        }
                      }
                      if (!isLoading) {
                        if (context.mounted) {
                          Navigator.pushReplacementNamed(
                            context,
                            arguments: sessionId,
                            RoutePaths.lectureView,
                          );
                        }
                      }
                    },
              child: isLoading
                  ? CircularProgressIndicator.adaptive(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    )
                  : null,
            );
          },
        ),
        32.ph,
      ],
    );
  }
}
