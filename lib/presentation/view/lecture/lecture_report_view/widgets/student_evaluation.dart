import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/stars_widget.dart';
import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/extensions/context.dart';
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

import '../../../../../core/helper_methods/helper_methods.dart';
import '../../../../controller/lecture_report_controller/lecturereport_state.dart';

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
    final lang = context.loc!;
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
              lang.question,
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
              TextedContainer(text: lang.choice1, height: 26.h, width: 68.w),
              TextedContainer(text: lang.choice1, height: 26.h, width: 68.w),
              const Spacer(),
              SvgPicture.asset(MyImages.arrowDown),
            ],
          ),
        ),
        const Spacer(),
        BlocConsumer(
          bloc: cubit,
          listener: (context, state) {
            if (state is PostSessionReportSucessState) {
              delightfulToast(
                message: "تم رفع التقرير بنجاح",
                context: context,
              );

              if (cubit.noAssignment) {
                Navigator.pushReplacementNamed(
                  context,
                  RoutePaths.lectureView,
                  arguments: sessionId,
                );
              } else {
                cubit.postSessionAssignment(sessionId: sessionId);
              }
            }

            if (state is PostSessionAssignmentSuccessState) {
              delightfulToast(
                message: "تم رفع التسليم بنجاح",
                context: context,
              );

              Navigator.pushReplacementNamed(
                context,
                RoutePaths.lectureView,
                arguments: sessionId,
              );
            }

            if (state is PostSessionReportErrorState) {
              delightfulToast(message: state.errorMessage, context: context);
            }

            if (state is PostSessionAssignmentErrorState) {
              delightfulToast(message: state.errorMessage, context: context);
            }
          },
          builder: (context, state) {
            bool isLoading =
                cubit.postSessionReportLoader ||
                cubit.postSessionAssignmentLoader;

            return CustomElevatedButton(
              color: MainColors.primary,
              width: 343.w,
              height: 48.h,
              radius: 16.r,
              text: lang.next,
              onPressed: isLoading
                  ? null
                  : () {
                      cubit.postSessionReport(
                        sessionId: sessionId,
                        programId: programId,
                        userId: userId,
                      );
                    },
              child: isLoading
                  ? CircularProgressIndicator.adaptive(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        MainColors.background,
                      ),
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
