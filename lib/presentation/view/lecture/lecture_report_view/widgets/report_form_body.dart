import 'dart:developer';

import 'package:eazifly/core/component/custom_drop_down.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_cubit.dart';
import 'package:eazifly/presentation/view/notification/notification_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ReportFormBody extends StatefulWidget {
  final int programId;
  final int userId;
  final int sessionId;
  const ReportFormBody({
    super.key,
    required this.programId,
    required this.userId,
    required this.sessionId,
  });

  @override
  State<ReportFormBody> createState() => _ReportFormBodyState();
}

class _ReportFormBodyState extends State<ReportFormBody> {
  late LecturereportCubit cubit;
  @override
  void initState() {
    cubit = LecturereportCubit.get(context);
    cubit.getReportQuestion();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // var cubit = LecturereportCubit.get(context);

    return Column(
      children: [
        24.ph,
        BlocBuilder(
          bloc: cubit,
          builder: (context, state) {
            if (cubit.getReportQuestionsLoader) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            var questionList = cubit.getReportQuestionsEntity?.data;
            log("this is the length of question list ${questionList?.length}");
            return Expanded(
              // height: 100.h,
              child: ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  var question = questionList?[index];
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("${question?.title}"),
                      8.ph,
                      CustomizedDropdownWidget(
                        hintText: "hintText",
                        items: question?.options
                            ?.map(
                              (e) => DropdownMenuItem(
                                value: e.id,
                                child: Text("${e.title}"),
                              ),
                            )
                            .toList(),
                        onChanged: (d) {},
                      ),
                    ],
                  );
                },
                separatorBuilder: (context, index) => 32.ph,
                itemCount: questionList?.length ?? 2,
              ),
            );
          },
        ),
        // TitledFormFieldItem(
        //   titleText: "سؤال 1",
        //   iconWidget: 0.ph,
        //   formfieldHintText: 'مثال :',
        // ),
        // 32.ph,
        // TitledFormFieldItem(
        //   titleText: "سؤال 1",
        //   iconWidget: 0.ph,
        //   formfieldHintText: 'مثال :',
        // ),
        // 32.ph,
        // TitledFormFieldItem(
        //   titleText: "سؤال 1",
        //   maxLines: 5,
        //   iconWidget: 0.ph,
        //   formfieldHintText: 'مثال :',
        // ),
        // const Spacer(),
        BlocBuilder(
          bloc: cubit,
          builder: (context, state) => CustomElevatedButton(
              color: MainColors.blueTextColor,
              width: 343.w,
              height: 48.h,
              radius: 16.r,
              text: "التالي",
              onPressed: cubit.postSessionReportLoader
                  ? () {}
                  : () async {
                      await cubit
                          .postSessionReport(
                        programId: widget.programId,
                        sessionId: widget.sessionId,
                        userId: widget.userId,
                        context: context,
                      )
                          .then(
                        (value) {
                          postAssignmentOptionModalSheet(
                            context,
                            cubit,
                          );
                        },
                      );
                    },
              child: cubit.postSessionReportLoader
                  ? const CircularProgressIndicator.adaptive()
                  : null),
        ),
        32.ph,
      ],
    );
  }
}

Future<dynamic> postAssignmentOptionModalSheet(
    BuildContext context, LecturereportCubit cubit) {
  return showModalSheet(
    isFixedSize: true,
    minHeight: 161.h,
    maxHeight: 162.h,
    context,
    widget: CustomBottomSheetDesign(
      height: 161.h,
      widget: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          24.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Text(
              "هل تريد إنشاء تسليم ؟",
              style: MainTextStyle.boldTextStyle(
                  fontSize: 14, color: MainColors.blackText),
            ),
          ),
          12.ph,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomElevatedButton(
                color: MainColors.blueTextColor,
                radius: 16.r,
                width: 167.5.w,
                text: "نعم",
                onPressed: () {
                  back(context);
                  cubit.incrementStepperIndex(
                      // noAssignment: true,
                      );
                },
              ),
              8.pw,
              CustomElevatedButton(
                color: MainColors.blueTextColor,
                radius: 16.r,
                width: 167.5.w,
                text: "لا",
                onPressed: () {
                  back(context);
                  cubit.incrementStepperIndex(
                    noAssignment: true,
                  );
                },
              ),
            ],
          )
        ],
      ),
    ),
  );
}
