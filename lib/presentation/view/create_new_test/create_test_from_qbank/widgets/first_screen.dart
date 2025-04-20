import 'dart:developer';

import 'package:eazifly/core/component/custom_animation.dart';
import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/component/essay_question_area.dart';
import 'package:eazifly/core/component/multiple_choise_area_widget.dart';
import 'package:eazifly/core/component/true_false_question_area_widget.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_new_test/create_new_test_cubit.dart';
import 'package:eazifly/presentation/view/edit_quiz_qustions/view/edit_question_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

class FirstScreen extends StatelessWidget {
  const FirstScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = CreateNewTestCubit.get(context);
    log("${cubit.postQuizEntities?.data?.questions?.length ?? 0}");
    return BlocBuilder(
      bloc: cubit,
      builder: (context, state) => Column(
        children: [
          32.ph,
          cubit.postQuizEntities!.data!.questions!.isEmpty
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Lottie.asset(CustomAnimation.noData),
                    Text(
                      "Question List is Empty",
                      style: MainTextStyle.boldTextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ],
                )
              : Expanded(
                  child: ListView.separated(
                    itemBuilder: (context, index) {
                      var questionItem =
                          cubit.postQuizEntities?.data?.questions?[index];
                      return questionItem?.type == "text"
                          ? EssayQuestionWidget(
                              questionNumber: index + 1,
                              type: questionItem?.type ?? "",
                              level: questionItem?.level ?? '',
                              controller: TextEditingController(
                                  text: questionItem?.title),
                            )
                          : questionItem?.type == "multiple_choice"
                              ? MultipleChoiseAreaWidget(
                                  enabled: false,
                                  questionNumber: index + 1,
                                  type: questionItem?.type ?? "",
                                  level: questionItem?.level ?? '',
                                  controller: TextEditingController(
                                      text: questionItem?.title),
                                  choices: List.generate(
                                    questionItem?.options?.length ?? 0,
                                    (index) {
                                      return Padding(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 6.h),
                                        child: MultipleChoiceWidget(
                                          enabled: false,
                                          isSelected: questionItem
                                                  ?.options?[index]
                                                  .optionStatus ==
                                              "correct",
                                          controller: TextEditingController(
                                              text: questionItem
                                                  ?.options?[index].title),
                                          symbol: answersSymbols[index],
                                        ),
                                      );
                                    },
                                  ),
                                )
                              : TrueFalseQuestionAreaWidget(
                                  controller: TextEditingController(
                                      text: questionItem?.title),
                                  choices: List.generate(
                                    2,
                                    (index) {
                                      return InkWell(
                                        onTap: () =>
                                            cubit.changeTrueFalseIndex(index),
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              vertical: 4.w),
                                          child: MultipleChoiceWidget(
                                              controller:
                                                  TextEditingController(),
                                              symbol: answersSymbols[index],
                                              isSelected: questionItem
                                                      ?.options?[index]
                                                      .optionStatus ==
                                                  "correct"),
                                        ),
                                      );
                                    },
                                  ),
                                );
                    },
                    itemCount:
                        cubit.postQuizEntities?.data?.questions?.length ?? 0,
                    separatorBuilder: (context, index) => 32.ph,
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                  ),
                ),
          if (cubit.postQuizEntities!.data!.questions!.isEmpty) ...{
            const Spacer(),
          },
          8.ph,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomElevatedButton(
                  onPressed: () {
                    cubit.incrementStepperIndex();
                  },
                  text: "التالي",
                  elevatedButtonheight: 46.h,
                  elevatedButtonWidth: 167.5,
                  color: MainColors.blueTextColor,
                  textColor: Colors.white,
                  radius: 16.r,
                ),
                8.pw,
                CustomElevatedButton(
                  onPressed: () {
                    cubit.regenerateQuiz();
                  },
                  text: "اعادة الاختيار",
                  elevatedButtonheight: 46.h,
                  elevatedButtonWidth: 167.5,
                  color: MainColors.white,
                  textColor: MainColors.blueTextColor,
                  radius: 16.r,
                  borderColor: MainColors.blueTextColor,
                ),
              ],
            ),
          ),
          32.ph,
        ],
      ),
    );
  }
}
