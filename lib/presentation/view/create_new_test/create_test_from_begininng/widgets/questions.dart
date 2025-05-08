import 'dart:developer';

import 'package:eazifly/core/component/custom_elevated_btn.dart';
import 'package:eazifly/core/enums/question_difficulity_enum.dart';
import 'package:eazifly/core/enums/question_type_enum.dart';
import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:eazifly/core/theme/colors/main_colors.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/create_test_from_begininng/createtestfrombeginning_cubit.dart';
import 'package:eazifly/presentation/view/create_new_test/create_test_from_begininng/chosen_questions_screen/wdgets/chosen_qustion_and_answer_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionsScreen extends StatelessWidget {
  const QuestionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = CreateTestFromBeginningCubit.get(context);
    return Form(
      key: cubit.questionListFormKey,
      child: ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          20.ph,
          Text(
            "تم اضافة ${cubit.chosenType.length} سؤال من ${cubit.numberOfQuestion.text}",
            style: MainTextStyle.boldTextStyle(fontSize: 14),
          ),
          16.ph,
          // if (cubit.chosenType.length !=
          //     int.parse(cubit.numberOfQuestion.text)) ...{
          //   Align(
          //     alignment: Alignment.centerLeft,
          //     child: SizedBox(
          //       width: 62.w,
          //       child: CustomMaterialButton(
          //         text: "أختر",
          //         onPressed: () {
                   
          //         },
          //         radius: 8.r,
          //         width: 62.w,
          //         height: 29.h,
          //         color: MainColors.lightblue,
          //         textColor: MainColors.blueTextColor,
          //       ),
          //     ),
          //   ),
          // },
          //! added question
          BlocBuilder(
            bloc: cubit,
            builder: (context, state) => ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                initVarsBeforeBuildList(context, index, cubit);
                return ChosenQusetionAndAnswerContainer(
                  onMultipleChoiceTap: () {},
                  questionNumber: index + 1,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return "برجاء إدخال السؤال";
                    }
                    return null;
                  },
                  trueFalseQIndex: index,
                  essayQuestionController: cubit.essayQuestionController[index],
                  controller: cubit.questionController[index],
                  difficultyLevel: cubit.difficultyLevel[index].title,
                  qType: cubit.chosenType[index].title,
                );
              },
              separatorBuilder: (context, index) => 32.ph,
              itemCount: cubit.chosenType.length,
            ),
          ),

          if (cubit.chosenType.length !=
              int.parse(cubit.numberOfQuestion.text)) ...{
            16.ph,
            Align(
              alignment: Alignment.center,
              child: CustomElevatedButton(
                elevatedButtonWidth: 149.w,
                elevatedButtonheight: 40.h,
                color: MainColors.blueTextColor,
                textSize: 16,
                radius: 16.r,
                text: "أضافة سوال",
                onPressed: () {
                   cubit.animateToPage(1);
                },
              ),
            ),
          }
        ],
      ),
    );
  }
}

initVarsBeforeBuildList(
  BuildContext context,
  int index,
  CreateTestFromBeginningCubit cubit,
) {
  if (index >= cubit.isInitialized.length || !cubit.isInitialized[index]) {
    cubit.questionController.add(TextEditingController());
    cubit.essayQuestionController.add(TextEditingController());
    cubit.isInitialized.add(true); // Mark as initialized
    for (var i = 0; i < int.parse(cubit.numberOfQuestion.text); i++) {
      if (cubit.questionType.name == "multipleChoice") {
        cubit.multiOptionsIndex.add(0);
        cubit.multipleChoicesControllers.add(
          List.generate(
            4,
            (index) => TextEditingController(),
          ),
        );

        log("m");
      }
    }
  }
}
