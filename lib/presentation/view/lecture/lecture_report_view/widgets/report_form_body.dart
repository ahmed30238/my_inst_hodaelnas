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
    super.initState();
    cubit = LectureReportCubit.get(context);

    // أفضل نهيّء الـ controller للـ scroll حتى لو البيانات لسه جاية
    cubit.initController();

    // جلب الأسئلة ثم تعبئة الـ controllers بعد نجاح الجلب
    cubit.getReportQuestion().then((_) {
      // تأكد من أن البيانات موجودة قبل الملء
      if ((cubit.getReportQuestionsEntity?.data?.isNotEmpty ?? false)) {
        cubit.fillAnswerController();
        cubit.fillNoteController();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: cubit.reportFormKey,
      child: Column(
        children: [
          24.ph,
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) {
              final questionList = cubit.getReportQuestionsEntity?.data;
              final loading = cubit.getReportQuestionsLoader;

              if (loading || questionList == null) {
                return const Center(child: CircularProgressIndicator());
              }

              // Logs آمنة — نتحقق من الطول قبل القراءة
              log("this is the length of question list ${questionList.length}");
              log(
                "answer controllers count is ${cubit.answerController.length}",
              );
              if (cubit.answerController.isNotEmpty) {
                log(
                  "answer controllers first text is ${cubit.answerController.first.text}",
                );
              }
              log(
                "number controllers count is ${cubit.numberController.length}",
              );
              if (cubit.numberController.isNotEmpty) {
                log(
                  "number controllers first text is ${cubit.numberController.first.text}",
                );
              }
              log("note controllers count is ${cubit.noteController.length}");

              return Expanded(
                child: ListView.separated(
                  controller: cubit.reportQuestionScrollController,
                  physics: const BouncingScrollPhysics(),
                  cacheExtent: 500,
                  itemBuilder: (context, index) {
                    // لو وصلنا لآخر عنصر وفي تحميل، نعرض المؤشر
                    if (index == questionList.length) {
                      if (cubit.isLoadingMore) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 12),
                          child: Center(
                            child: CircularProgressIndicator.adaptive(),
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    }

                    final question = questionList[index];

                    int textControllerIndex = 0;
                    int numberControllerIndex = 0;
                    for (int i = 0; i < index; i++) {
                      final t = questionList[i].type;
                      if (t == "text") textControllerIndex++;
                      if (t == "number") numberControllerIndex++;
                    }

                    TextEditingController getTextControllerSafely(int idx) {
                      if (idx >= 0 && idx < cubit.answerController.length) {
                        return cubit.answerController[idx];
                      }
                      return TextEditingController();
                    }

                    TextEditingController getNumberControllerSafely(int idx) {
                      if (idx >= 0 && idx < cubit.numberController.length) {
                        return cubit.numberController[idx];
                      }
                      return TextEditingController();
                    }

                    // TextEditingController getNoteControllerSafely(int idx) {
                    //   if (idx >= 0 && idx < cubit.noteController.length) {
                    //     return cubit.noteController[idx];
                    //   }
                    //   return TextEditingController();
                    // }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("${question.title}"),
                        8.ph,
                        if (question.type == "text") ...[
                          CustomTextFormField(
                            hintText: "اكتب اجابة السؤال",
                            controller: getTextControllerSafely(
                              textControllerIndex,
                            ),
                            validator: customValidation,
                          ),
                          8.ph,
                        ] else if (question.type == "number") ...[
                          CustomTextFormField(
                            maxLines: 1,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                            ],
                            keyboardType: TextInputType.number,
                            hintText: "اكتب اجابة السؤال",
                            controller: getNumberControllerSafely(
                              numberControllerIndex,
                            ),
                            validator: customValidation,
                          ),
                          8.ph,
                        ] else ...[
                          CustomizedDropdownWidget(
                            hintText: "اختر اجابة السؤال",
                            validator: (val) =>
                                val == null ? "من فضلك اختر الاجابة" : null,
                            items: question.options
                                ?.map(
                                  (e) => DropdownMenuItem(
                                    value: e.id,
                                    child: Text("${e.title}"),
                                  ),
                                )
                                .toList(),
                            onChanged: (val) {
                              if (val != null && question.id != null) {
                                cubit.setDropdownAnswer(question.id!, val);
                              }
                              log("Question ${question.id}: Selected $val");
                            },
                          ),
                          8.ph,
                        ],
                        // CustomTextFormField(
                        //   hintText: "ملاحظات (اختياري)",
                        //   controller: getNoteControllerSafely(index),
                        //   validator: null,
                        // ),
                      ],
                    );
                  },
                  separatorBuilder: (context, index) => 32.ph,
                  itemCount:
                      questionList.length + (cubit.isLoadingMore ? 1 : 0),
                ),
              );
            },
          ),
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) => CustomElevatedButton(
              color: MainColors.primary,
              width: 343.w,
              height: 48.h,
              radius: 16.r,
              text: "التالي",
              onPressed: () {
                if (!cubit.reportFormKey.currentState!.validate()) {
                  return;
                }
                postAssignmentOptionModalSheet(context, cubit);
              },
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
                  cubit.incrementStepperIndex();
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
                  cubit.iWillNotAddAssignment();
                  cubit.incrementStepperIndex();
                },
              ),
            ],
          ),
        ],
      ),
    ),
  );
}
