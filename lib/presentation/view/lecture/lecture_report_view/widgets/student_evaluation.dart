import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/stars_widget.dart';
import 'package:eazifly/core/component/texted_container.dart';
import 'package:eazifly/core/extensions/context.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/extensions/widgets_extensions.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_cubit.dart';
import 'package:eazifly/presentation/view/improvement/student_data_view/widgets/checked_box_list_tile_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/helper_methods/helper_methods.dart';
import '../../../../controller/lecture_report_controller/lecturereport_state.dart';

class StudentEvaluation extends StatefulWidget {
  final int sessionId;
  final int programId;
  final List<int> userId;

  const StudentEvaluation({
    super.key,
    required this.sessionId,
    required this.programId,
    required this.userId,
  });

  @override
  State<StudentEvaluation> createState() => _StudentEvaluationState();
}

class _StudentEvaluationState extends State<StudentEvaluation> {
  late final LectureReportCubit cubit;

  @override
  void initState() {
    cubit = LectureReportCubit.get(context);

    cubit.getRateOptions();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
            rating: cubit.rate,
            starSize: 40.r,
            onRatingUpdate: cubit.onUpdateRate,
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
        10.ph,

        BlocBuilder<LectureReportCubit, LecturereportState>(
          builder: (context, state) {
            if (cubit.getRateOptionsLoader) {
              return Center(child: CircularProgressIndicator.adaptive());
            }
            var rateOptions = cubit.getRateOptionsEntity?.data;
            return Container(
              width: 311.w,
              constraints: BoxConstraints(maxHeight: 150.h),
              decoration: BoxDecoration(
                borderRadius: 12.cr,
                border: Border.all(color: MainColors.primary, width: 1.w),
              ),
              child: ListView.builder(
                itemBuilder: (context, index) {
                  var option = rateOptions?[index];
                  return CheckedBoxListTileItem(
                    isNoImage: true,
                    onChanged: (value) {
                      cubit.onUpdateOptionsValue(index, value ?? false);
                    },
                    name: option?.title ?? "",
                    value: cubit.optionsValue[index],
                  );
                },
                itemCount: rateOptions?.length ?? 0,
              ),
            );
          },
        ),

        8.ph,
        BlocBuilder<LectureReportCubit, LecturereportState>(
          builder: (context, state) {
            if (cubit.rateOptionTitle.isEmpty) {
              return SizedBox.shrink();
            }
            return Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              width: 311.h,
              height: 44.h,
              decoration: BoxDecoration(
                borderRadius: 12.cr,
                color: MainColors.inputFill,
                border: Border.all(color: MainColors.surfaceVariant),
              ),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) => TextedContainer(
                  text: cubit.rateOptionTitle[index],
                  height: 26.h,
                ),
                separatorBuilder: (context, index) => 8.pw,
                itemCount: cubit.rateOptionTitle.length,
              ),
            );
          },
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

              Future.microtask(() {
                if (context.mounted) {
                  cubit.rateMeetingSession(sessionId: widget.sessionId);
                }
              });
            }

            // Handle RateMeetingSession Success
            if (state is RateMeetingSessionSuccessState) {
              delightfulToast(
                message: "تم رفع التقييم بنجاح",
                context: context,
              );

              // Navigate or post assignment after rating is done
              Future.microtask(() {
                if (context.mounted) {
                  if (cubit.noAssignment) {
                    Navigator.pushReplacementNamed(
                      context,
                      RoutePaths.lectureView,
                      arguments: widget.sessionId,
                    );
                  } else {
                    cubit.postSessionAssignment(sessionId: widget.sessionId);
                  }
                }
              });
            }

            // Handle PostSessionAssignment Success
            if (state is PostSessionAssignmentSuccessState) {
              delightfulToast(
                message: "تم رفع التسليم بنجاح",
                context: context,
              );

              Navigator.pushReplacementNamed(
                context,
                RoutePaths.lectureView,
                arguments: widget.sessionId,
              );
            }

            // Handle Errors
            if (state is PostSessionReportErrorState) {
              delightfulToast(message: state.errorMessage, context: context);
            }

            if (state is PostSessionAssignmentErrorState) {
              delightfulToast(message: state.errorMessage, context: context);
            }

            if (state is RateMeetingSessionErrorState) {
              delightfulToast(message: state.errorMessage, context: context);
            }
          },
          builder: (context, state) {
            bool isLoading =
                cubit.postSessionReportLoader ||
                cubit.postSessionAssignmentLoader ||
                cubit.rateMeetingSessionLoader;

            return CustomElevatedButton(
              color: MainColors.primary,
              width: 343.w,
              height: 48.h,
              radius: 16.r,
              text: lang.next,
              onPressed: isLoading
                  ? null
                  : () {
                      if (cubit.rateOptionId.isEmpty) {
                        if (cubit.rateOptionId.isEmpty) {
                          delightfulToast(
                            message: "يجب اختيار احد العناصر",
                            context: context,
                          );
                          return;
                        }
                      }
                      cubit.postSessionReport(
                        sessionId: widget.sessionId,
                        programId: widget.programId,
                        userId: widget.userId,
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
