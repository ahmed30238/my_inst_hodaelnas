import 'dart:developer';

import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/routes/paths.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/controller/layout/layout_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PublishButton extends StatelessWidget {
  const PublishButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var cubit = CreateTestFromBeginningCubit.get(context);
    return BlocBuilder(
      bloc: cubit,
      builder: (context, state) {
        var currentNumberOfQuestion = cubit.chosenType.length;
        var chosenNumberOfQuestion = cubit.numberOfQuestion.text.isNotEmpty
            ? cubit.numberOfQuestion.text
            : "0";
        print(currentNumberOfQuestion);
        print(chosenNumberOfQuestion);
        bool isEqual =
            currentNumberOfQuestion == int.parse(chosenNumberOfQuestion);
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: CustomElevatedButton(
            width: 343.w,
            text: cubit.stepperIndex == 1
                ? "بدء وضع الأسئلة"
                : cubit.stepperIndex == 2
                    ? "نشر الاسئلة"
                    : "اختيار الطلاب",
            onPressed: cubit.stepperIndex == 1
                ? () {
                    if (cubit.generalQuestionSpecificationFormKey.currentState!
                        .validate()) {
                      cubit.incrementStepperIndex();
                    }
                    log("${cubit.deadlineController.text} ${cubit.numberOfQuestion.text}");
                  }
                : cubit.stepperIndex == 2
                    ? () async {
                        if (cubit.questionListFormKey.currentState!
                            .validate()) {
                          if (isEqual) {
                            await cubit.initPostQuizCycle(context);
                          } else {
                            delightfulToast(
                              message:
                                  "يجب ان يتساوي عدد الاسالة المختارة مع عدد الاسالة الفعلية",
                              context: context,
                            );
                          }
                          log("$isEqual");
                        }
                      }
                    : cubit.assignUsersToQuizLoader
                        ? () {}
                        : () async {
                            if (cubit.selectedUsersIds.isNotEmpty) {
                              await cubit.assignUsersToQuiz(context);
                            } else {
                              delightfulToast(
                                  message: "يرجي اختيار احد الطلاب",
                                  context: context);
                            }
                            context.read<LayoutCubit>().changeIndex(1);
                            Future.delayed(const Duration(milliseconds: 100),
                                () {
                              Navigator.pushReplacementNamed(
                                  context, RoutePaths.layoutPath);
                            });
                          },

            //  cubit.postQuestionLoader
            //     ? () {}
            //     : () async {
            //         print(cubit.questions.length);
            //         // if (cubit.questions.isEmpty) {
            //         //   showAdaptiveDialog(
            //         //     context: context,
            //         //     builder: (context) => CustomDialog(
            //         //       title: "لا يمكن النشر ",
            //         //       subTitle: "برجاء إختيار علي الأقل سوال وإجابة",
            //         //       width: 298.w,
            //         //       height: 282.h,
            //         //       image: MyImages.randomPaperBag,
            //         //     ),
            //         //   );
            //         // } else {
            //         // if (cubit.programFormKey.currentState!.validate()) {
            //         cubit.submitQuestions();
            //         await cubit.postQuestion();
            //         cubit.clearQuestionControllers();

            //         // }
            //       },
            radius: 16.r,
            height: 48.h,
            color: MainColors.blueTextColor,
            child: cubit.postQuestionLoader
                ? const CircularProgressIndicator.adaptive()
                : null,
          ),
        );
      },
    );
  }
}
