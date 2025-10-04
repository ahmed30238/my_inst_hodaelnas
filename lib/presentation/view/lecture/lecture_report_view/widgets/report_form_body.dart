import 'dart:developer';

import 'package:eazifly/core/component/custom_drop_down.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/custom_form_field.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/lecture_report_controller/lecturereport_cubit.dart';
import 'package:eazifly/presentation/view/notification/notification_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  late LectureReportCubit cubit;

  @override
  void initState() {
    cubit = LectureReportCubit.get(context);
    cubit.getReportQuestion().then((value) {
      cubit.fillAnswerController();
      cubit.fillNoteController();
    },);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // var cubit = LecturereportCubit.get(context);

    return Form(
      key: cubit.reportFormKey,
      child: Column(
        children: [
          24.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              if (cubit.getReportQuestionsLoader) {
                return const Center(child: CircularProgressIndicator());
              }
              var questionList = cubit.getReportQuestionsEntity?.data;
              log(
                "this is the length of question list ${questionList?.length}",
              );

              log(
                "answer controllers count is ${cubit.answerController.length}",
              );
              log(
                "answer controllers text is ${cubit.answerController.first.text}",
              );
              log(
                "number controllers count is ${cubit.numberController.length}",
              );
              log(
                "number controllers text is ${cubit.numberController.first.text}",
              );
              log("note controllers count is ${cubit.noteController.length}");

              return Expanded(
                child: ListView.separated(
                  shrinkWrap: true,
                  // physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    var question = questionList?[index];

                    int textControllerIndex = 0;
                    for (int i = 0; i < index; i++) {
                      if (questionList?[i].type == "text") {
                        textControllerIndex++;
                      }
                    }
                    int numberControllerIndex = 0;
                    for (int i = 0; i < index; i++) {
                      if (questionList?[i].type == "number") {
                        numberControllerIndex++;
                      }
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("${question?.title}"),
                        8.ph,
                        if (question?.type == "text") ...{
                          CustomTextFormField(
                            hintText: "اكتب اجابة السؤال",
                            controller:
                                cubit.answerController[textControllerIndex],
                            validator: customValidation,
                          ),
                          8.ph,
                          // CustomTextFormField(
                          //   hintText: "ملاحظات (اختياري)",
                          //   controller: cubit.noteController[index],
                          //   maxLines: 2,
                          //   validator: null, // النوت اختيارية
                          // ),
                        } else if (question?.type == "number") ...{
                          CustomTextFormField(
                            maxLines: 1,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            keyboardType: TextInputType.number,
                            hintText: "اكتب اجابة السؤال",
                            controller:
                                cubit.numberController[numberControllerIndex],
                            validator: customValidation,
                          ),
                          8.ph,
                        } else ...{
                          CustomizedDropdownWidget(
                            hintText: "اختر اجابة السؤال",

                            validator: (val) =>
                                val == null ? "من فضلك اختر الاجابة" : null,
                            items: question?.options
                                ?.map(
                                  (e) => DropdownMenuItem(
                                    value: e.id,
                                    child: Text("${e.title}"),
                                  ),
                                )
                                .toList(),
                            onChanged: (val) {
                              if (val != null && question?.id != null) {
                                cubit.setDropdownAnswer(question!.id!, val);
                              }
                              log("Question ${question?.id}: Selected $val");
                            },
                          ),
                          8.ph,
                          // حقل النوت لسؤال الاختيار المتعدد
                          // CustomTextFormField(
                          //   hintText: "ملاحظات (اختياري)",
                          //   controller: cubit.noteController[index],
                          //   maxLines: 2,
                          //   validator: null, // النوت اختيارية
                          // ),
                        },
                      ],
                    );
                  },
                  separatorBuilder: (context, index) => 32.ph,
                  itemCount: questionList?.length ?? 0,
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
              color: MainColors.primary,
              width: 343.w,
              height: 48.h,
              radius: 16.r,
              text: "التالي",
              onPressed: cubit.postSessionReportLoader
                  ? () {}
                  : () async {
                      await cubit.postSessionReport(
                        programId: widget.programId,
                        sessionId: widget.sessionId,
                        userId: widget.userId,
                        context: context,
                      );
                    },
              child: cubit.postSessionReportLoader
                  ? const CircularProgressIndicator.adaptive()
                  : null,
            ),
          ),
          32.ph,
        ],
      ),
    );
  }
}

Future<dynamic> postAssignmentOptionModalSheet(
  BuildContext context,
  LectureReportCubit cubit,
) {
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
                fontSize: 14,
                color: MainColors.onSecondary,
              ),
            ),
          ),
          12.ph,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomElevatedButton(
                color: MainColors.primary,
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
                color: MainColors.primary,
                radius: 16.r,
                width: 167.5.w,
                text: "لا",
                onPressed: () {
                  back(context);
                  cubit.incrementStepperIndex(noAssignment: true);
                },
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
